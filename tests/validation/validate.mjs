import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { readFileSync } from 'node:fs';
import { posix as path } from 'node:path';
import { fileURLToPath } from 'node:url';
import GithubSlugger from 'github-slugger';
import { JSDOM } from 'jsdom';
import { marked } from 'marked';
import { parse as yaml, parseAllDocuments } from 'yaml';

const root = fileURLToPath(new URL('../../', import.meta.url));
const name = 'infra-architecture-skill';
const pkg = `skills/${name}/`;
const files = new Set(execFileSync('git', [
  'ls-files', '-z', '--cached', '--others', '--exclude-standard'
], { cwd: root, encoding: 'utf8' }).split('\0').filter(Boolean));

function read(file) {
  assert(files.has(file), `Missing file or incorrect case: ${file}`);
  return readFileSync(root + file, 'utf8').replaceAll('\r\n', '\n');
}

const sensitive = /(^|\/)(\.env(?:\..+)?|\.terraform\/.*|[^/]*\.(?:tfstate(?:\..*)?|tfplan|tfvars(?:\.json)?|pem|key|pfx|p12)|id_(?:rsa|ed25519)|credentials)$/i;
for (const file of files) {
  assert(!sensitive.test(file) || path.basename(file) === '.env.example', `Private file: ${file}`);
  if (/^examples\/.*\.ya?ml$/.test(file)) {
    const docs = parseAllDocuments(read(file));
    assert(docs.length, `Empty YAML file: ${file}`);
    for (const doc of docs) {
      if (doc.errors.length) throw new Error(`${file}: ${doc.errors[0].message}`);
    }
  }
  if (file.startsWith(pkg)) {
    assert(/^(?:SKILL\.md|LICENSE|NOTICE|agents\/openai\.yaml|assets\/templates\/[^/]+\.md|references\/[^/]+\.md)$/.test(file.slice(pkg.length)),
      `Unexpected file in the installable skill: ${file}`);
  }
}

assert(!files.has('SKILL.md'), 'A root SKILL.md would hide the nested package');
for (const file of ['README.md', 'tests/scenarios.md', 'docs/installation.md', 'docs/usage.md']) {
  assert(read(file).trim(), `Empty document: ${file}`);
}
for (const file of ['LICENSE', 'NOTICE']) {
  assert.equal(read(pkg + file), read(file), `Synchronize both copies of ${file}`);
}
const skill = read(pkg + 'SKILL.md');
const front = skill.match(/^---\n([\s\S]*?)\n---\n/);
assert(front && skill.slice(front[0].length).trim(), 'Expected YAML frontmatter and skill instructions');
const meta = yaml(front[1]);
assert.equal(meta.name, name, 'The skill name must match its directory');
const supported = ['name', 'description', 'license', 'allowed-tools', 'metadata'];
for (const key of Object.keys(meta)) assert(supported.includes(key), `Unexpected skill field: ${key}`);
assert(typeof meta.description === 'string' && meta.description.trim() && meta.description.length <= 1024,
  'Provide a description of 1–1024 characters');
const ui = yaml(read(pkg + 'agents/openai.yaml')).interface;
for (const field of ['display_name', 'short_description', 'default_prompt']) {
  assert(typeof ui?.[field] === 'string' && ui[field].trim(), `Missing interface.${field}`);
}
assert(ui.default_prompt.includes('$' + name), 'Starter prompt must reference the skill');
for (const template of ['architecture', 'inventory', 'security-review']) {
  assert(read(pkg + 'assets/templates/' + template + '.md').trim(), `Empty template: ${template}`);
}

// Parse each document once, so a link may point to a later file or a duplicate heading.
const documents = new Map();
for (const file of files) {
  if (!file.endsWith('.md')) continue;
  const slugger = new GithubSlugger();
  const doc = { headings: new Set(), links: [], graphs: [] };
  marked.walkTokens(marked.lexer(read(file)), token => {
    if (token.type === 'heading') doc.headings.add(slugger.slug(token.text));
    if (token.type === 'link' || token.type === 'image') doc.links.push(token.href);
    if (token.type === 'code' && token.lang === 'mermaid') doc.graphs.push(token.text);
  });
  documents.set(file, doc);
}

function checkLink(file, href) {
  const [base, fragment] = href.split('#');
  const relative = decodeURIComponent(base.split('?')[0]);
  const target = relative ? path.join(path.dirname(file), relative) : file;
  const label = `${file} -> ${href}`;
  if (file.startsWith(pkg)) assert(target.startsWith(pkg), `Link leaves the skill: ${label}`);
  const prefix = target.endsWith('/') ? target : target + '/';
  assert(files.has(target) || [...files].some(f => f.startsWith(prefix)), `Broken link: ${label}`);
  if (!fragment) return;
  const range = fragment.match(/^L(\d+)(?:-L(\d+))?$/);
  if (range) {
    const start = Number(range[1]);
    const end = Number(range[2] ?? start);
    assert(start >= 1 && end >= start && end <= read(target).trimEnd().split('\n').length,
      `Invalid line range: ${label}`);
  } else {
    assert(documents.get(target)?.headings.has(decodeURIComponent(fragment)), `Missing heading: ${label}`);
  }
}

const examples = new Set([...files].filter(f => /^examples\/[^/]+\//.test(f)).map(f => f.split('/')[1]));
assert(examples.size > 0, 'No infrastructure examples found');
for (const example of examples) {
  const dir = `examples/${example}/`;
  assert(read(dir + 'README.md').trim(), `Missing example instructions: ${dir}`);
  assert([...files].some(f => f.startsWith(dir) && f.endsWith('.tf')), `No Terraform inputs: ${dir}`);
  assert(documents.get(dir + 'expected.md')?.graphs.length, `No expected diagram: ${dir}expected.md`);
}

// Mermaid needs a DOM for its label sanitizer.
globalThis.window = new JSDOM('').window;
globalThis.document = window.document;
const { default: mermaid } = await import('mermaid');
mermaid.initialize({ startOnLoad: false, securityLevel: 'strict' });
let linkCount = 0;
let graphCount = 0;
async function checkGraph(file, source) {
  try {
    await mermaid.parse(source);
    graphCount++;
  } catch (error) {
    throw new Error(`Invalid Mermaid in ${file}: ${error.message}`);
  }
}

for (const [file, doc] of documents) {
  for (const href of doc.links) {
    if (/^(https?:|mailto:)/i.test(href)) continue;
    checkLink(file, href);
    linkCount++;
  }
  for (const [index, graph] of doc.graphs.entries()) await checkGraph(`${file} diagram ${index + 1}`, graph);
}
for (const file of files) {
  if (file.endsWith('.mmd')) await checkGraph(file, read(file));
}
console.log(`Validated ${name}, ${examples.size} examples, ${documents.size} documents, ${linkCount} local links and ${graphCount} Mermaid diagrams.`);
