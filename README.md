## Codebase Navigator 🗺️

A weekly "Did you know?" lesson generator that helps new (and existing!) engineers learn about your codebase systematically.

### What It Does

- Auto-discovers relevant files for each topic
- Generates structured lessons week-by-week
- Breaks down tribal knowledge into digestible chunks
- Creates hands-on exercises

### Topics Covered (8 weeks)

1. **Authentication & Authorization** - How our auth system works
2. **Error Handling Patterns** - Custom errors, logging, middleware
3. **Testing Strategy** - Test frameworks, coverage, patterns
4. **Deployment Process** - CI/CD, environments, rollbacks
5. **Database Schema & Migrations** - Schema design, migration patterns
6. **API Design Patterns** - REST conventions, versioning
7. **Frontend Architecture** - Component structure, state management
8. **Configuration Management** - Env vars, secrets, feature flags

### Quick Start

```bash
curl -O https://raw.githubusercontent.com/gianramirez/codebase-navigator/master/navigator.sh
chmod +x navigator.sh

# Edit configuration
nano navigator.sh
# Set REPO_PATH="/path/to/your/repo"

# Generate first lesson
./navigator.sh
```

### Output Example

```markdown
# 📚 Codebase Lesson - Week 1

## Topic: Authentication & Authorization

### Key Files
- `src/middleware/auth.js`
- `src/models/user.js`
- `src/services/jwt.js`

### Common Patterns
- JWT tokens stored in httpOnly cookies
- Session management via Redis
- Permission checks use role-based access control

### Try It Yourself
1. Find the relevant files above
2. Read through the implementation
3. Try making a small change in a test branch
```

### Scheduling

**Weekly delivery:**
```bash
# crontab -e
0 9 * * MON /path/to/navigator.sh | mail -s "Codebase Lesson" team@example.com
```

**Clawdbot:**
```bash
clawdbot cron add \
  --name "Codebase Navigator" \
  --cron "0 9 * * MON" \
  --tz "America/New_York" \
  --session isolated \
  --message "Generate and send this week's codebase lesson" \
  --deliver
```

### Customization

**Add your own topics:**
```bash
declare -A TOPICS=(
    [1]="Your Custom Topic"
    [2]="Another Topic"
    # ...
)
```

**Auto-increment weeks:**
```bash
# Store current week in a file
echo $(($(cat .current_week) + 1)) > .current_week
CURRENT_WEEK=$(cat .current_week)
```

### TODO

- [ ] Set `REPO_PATH` to your repository
- [ ] Customize topics in `TOPICS` array
- [ ] Fill in "TODO" sections in generated lessons
- [ ] Set up weekly cron job
- [ ] Create a shared folder (Confluence, Notion) for lessons

### Tips

- **Keep it updated:** Re-run lessons when code changes
- **Involve the team:** Ask experts to review/enhance lessons
- **Make it interactive:** Add exercises, quizzes, challenges
- **Track progress:** New engineers check off completed lessons

---

*Because tribal knowledge should be written down* 📖
