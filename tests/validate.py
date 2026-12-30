from pathlib import Path
import re

skills = list(Path('skills').glob('*/SKILL.md'))
assert len(skills) == 8, 'Expected eight skills'
for skill in skills:
    content = skill.read_text()
    match = re.match(r'^---\nname: ([a-z0-9-]+)\ndescription: (.+)\n---\n', content)
    assert match and match.group(1) == skill.parent.name, f'Invalid frontmatter: {skill}'
print('Skill metadata is valid')
