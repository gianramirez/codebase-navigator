#!/bin/bash
# Codebase Navigator - Weekly "Did you know?" lessons about your codebase
# Auto-generates context from code analysis

set -e

# ============================================
# CONFIGURATION
# ============================================

REPO_PATH="[/path/to/your/repo]"
OUTPUT_DIR="./lessons"
CURRENT_WEEK=1

# Topics to cover (edit these based on your codebase)
declare -A TOPICS=(
    [1]="Authentication & Authorization"
    [2]="Error Handling Patterns"
    [3]="Testing Strategy"
    [4]="Deployment Process"
    [5]="Database Schema & Migrations"
    [6]="API Design Patterns"
    [7]="Frontend Architecture"
    [8]="Configuration Management"
)

# ============================================
# FUNCTIONS
# ============================================

generate_lesson() {
    local week=$1
    local topic="${TOPICS[$week]}"
    local output="$OUTPUT_DIR/week-$week.md"
    
    mkdir -p "$OUTPUT_DIR"
    
    echo "📚 Generating Week $week: $topic"
    
    cat > "$output" << EOF
# 📚 Codebase Lesson - Week $week

## Topic: $topic

### Overview
<!-- Auto-generated context about this topic -->

EOF
    
    # Analyze codebase for relevant files
    case $week in
        1)
            echo "### Key Files" >> "$output"
            find "$REPO_PATH" -type f \( -name "*auth*" -o -name "*login*" -o -name "*session*" \) -not -path "*/node_modules/*" -not -path "*/.git/*" | head -10 | while read file; do
                echo "- \`$file\`" >> "$output"
            done
            
            echo "" >> "$output"
            echo "### Common Patterns" >> "$output"
            echo "<!-- TODO: Add your auth patterns here -->" >> "$output"
            echo "- JWT tokens stored in..." >> "$output"
            echo "- Session management via..." >> "$output"
            echo "- Permission checks use..." >> "$output"
            ;;
        2)
            echo "### Error Handling Files" >> "$output"
            find "$REPO_PATH" -type f \( -name "*error*" -o -name "*exception*" \) -not -path "*/node_modules/*" -not -path "*/.git/*" | head -10 | while read file; do
                echo "- \`$file\`" >> "$output"
            done
            
            echo "" >> "$output"
            echo "### Our Approach" >> "$output"
            echo "<!-- TODO: Document your error handling -->" >> "$output"
            echo "- Custom error classes: \`AppError\`, \`ValidationError\`" >> "$output"
            echo "- Centralized error middleware" >> "$output"
            echo "- Logging strategy" >> "$output"
            ;;
        3)
            echo "### Test Structure" >> "$output"
            find "$REPO_PATH" -type f \( -name "*.test.*" -o -name "*.spec.*" \) -not -path "*/node_modules/*" | head -10 | while read file; do
                echo "- \`$file\`" >> "$output"
            done
            
            echo "" >> "$output"
            echo "### Testing Conventions" >> "$output"
            echo "<!-- TODO: Document your testing approach -->" >> "$output"
            echo "- Test framework: Jest / Mocha / etc." >> "$output"
            echo "- Coverage requirements" >> "$output"
            echo "- Integration test patterns" >> "$output"
            ;;
        *)
            echo "### Key Concepts" >> "$output"
            echo "<!-- TODO: Add content for: $topic -->" >> "$output"
            ;;
    esac
    
    cat >> "$output" << EOF

### Try It Yourself
<!-- Hands-on exercise -->
1. Find the relevant files above
2. Read through the implementation
3. Try making a small change in a test branch

### Questions?
Ask in #engineering or ping the team members who work in this area.

---
*Generated on $(date '+%Y-%m-%d')*
EOF
    
    echo "✅ Lesson saved to: $output"
}

# ============================================
# MAIN
# ============================================

if [[ "$REPO_PATH" == "[/path/to/your/repo]" ]]; then
    echo "❌ Error: Please configure REPO_PATH in the script"
    exit 1
fi

if [[ ! -d "$REPO_PATH" ]]; then
    echo "❌ Error: REPO_PATH does not exist: $REPO_PATH"
    exit 1
fi

# Generate lesson for current week
generate_lesson $CURRENT_WEEK

echo ""
echo "📧 To send this lesson:"
echo "   cat $OUTPUT_DIR/week-$CURRENT_WEEK.md | mail -s 'Codebase Lesson Week $CURRENT_WEEK' team@example.com"
echo ""
echo "🔄 To generate next week's lesson, update CURRENT_WEEK=$((CURRENT_WEEK + 1)) in the script"
