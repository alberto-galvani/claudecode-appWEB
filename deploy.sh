#!/bin/bash
# Deployment script for NicheContent Pro sites

echo "=================================================="
echo "  NicheContent Pro - Automated Deployment"
echo "=================================================="
echo ""

# Check if sites have been generated
if [ ! -d "generated_sites" ]; then
    echo "❌ Error: No generated sites found!"
    echo "   Please run 'python3 generator.py' first."
    exit 1
fi

# Function to deploy to Netlify
deploy_to_netlify() {
    local site_dir=$1
    local site_name=$2

    echo "📤 Deploying $site_name to Netlify..."

    if ! command -v netlify &> /dev/null; then
        echo "⚠️  Netlify CLI not installed. Installing..."
        npm install -g netlify-cli
    fi

    cd "$site_dir"
    netlify deploy --prod --dir .
    cd - > /dev/null

    echo "✅ $site_name deployed!"
    echo ""
}

# Function to deploy to Vercel
deploy_to_vercel() {
    local site_dir=$1
    local site_name=$2

    echo "📤 Deploying $site_name to Vercel..."

    if ! command -v vercel &> /dev/null; then
        echo "⚠️  Vercel CLI not installed. Installing..."
        npm install -g vercel
    fi

    cd "$site_dir"
    vercel --prod
    cd - > /dev/null

    echo "✅ $site_name deployed!"
    echo ""
}

# Function to setup GitHub Pages
setup_github_pages() {
    local site_dir=$1
    local site_name=$2
    local repo_name=$(echo "$site_name" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')

    echo "📤 Setting up GitHub Pages for $site_name..."
    echo ""
    echo "Manual steps required:"
    echo "1. Create a new GitHub repository named: $repo_name"
    echo "2. Run these commands:"
    echo ""
    echo "   cd $site_dir"
    echo "   git init"
    echo "   git add ."
    echo "   git commit -m 'Initial commit'"
    echo "   git branch -M main"
    echo "   git remote add origin https://github.com/YOUR-USERNAME/$repo_name.git"
    echo "   git push -u origin main"
    echo ""
    echo "3. Go to repository Settings > Pages"
    echo "4. Select 'main' branch as source"
    echo "5. Your site will be live at: https://YOUR-USERNAME.github.io/$repo_name"
    echo ""
}

# Main menu
echo "Choose deployment platform:"
echo ""
echo "1) Netlify (Recommended - Easy, Fast, Free SSL)"
echo "2) Vercel (Great alternative, Free SSL)"
echo "3) GitHub Pages (100% Free, Manual setup)"
echo "4) Generate instructions only (No deployment)"
echo ""
read -p "Enter choice (1-4): " choice

case $choice in
    1)
        echo ""
        echo "📱 Deploying to Netlify..."
        echo ""
        for dir in generated_sites/*/; do
            site_name=$(basename "$dir")
            deploy_to_netlify "$dir" "$site_name"
        done
        ;;
    2)
        echo ""
        echo "📱 Deploying to Vercel..."
        echo ""
        for dir in generated_sites/*/; do
            site_name=$(basename "$dir")
            deploy_to_vercel "$dir" "$site_name"
        done
        ;;
    3)
        echo ""
        for dir in generated_sites/*/; do
            site_name=$(basename "$dir")
            setup_github_pages "$dir" "$site_name"
        done
        ;;
    4)
        echo ""
        echo "📝 Deployment instructions have been saved to DEPLOYMENT.md"
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac

echo ""
echo "=================================================="
echo "  ✅ Deployment process complete!"
echo "=================================================="
echo ""
echo "🎯 Next Steps:"
echo ""
echo "1. Update AdSense ID in all HTML files"
echo "2. Update Amazon Associates tag in all HTML files"
echo "3. Submit sitemaps to Google Search Console"
echo "4. Share your sites on social media"
echo "5. Monitor traffic and revenue"
echo ""
echo "💰 Remember: Real revenue takes time and traffic!"
echo "   Be patient and keep creating quality content."
echo ""
