#!/bin/bash

# NicheContent Pro - Quick Start Script
# This script guides you through setup and deployment

clear

echo "=========================================="
echo "  🚀 NicheContent Pro - Quick Start"
echo "=========================================="
echo ""
echo "This script will help you:"
echo "  1. Generate your niche sites"
echo "  2. Update monetization IDs"
echo "  3. Deploy to hosting"
echo ""
read -p "Press Enter to begin..."

# Step 1: Generate sites
echo ""
echo "=========================================="
echo "  Step 1: Generating Sites"
echo "=========================================="
echo ""

if [ ! -f "generator.py" ]; then
    echo "❌ Error: generator.py not found!"
    echo "   Please run this script from the project directory."
    exit 1
fi

python3 generator.py

if [ $? -ne 0 ]; then
    echo ""
    echo "❌ Error generating sites!"
    exit 1
fi

echo ""
echo "✅ Sites generated successfully!"
echo ""
read -p "Press Enter to continue..."

# Step 2: Monetization setup
clear
echo "=========================================="
echo "  Step 2: Monetization Setup"
echo "=========================================="
echo ""
echo "You need to set up two accounts:"
echo ""
echo "1. Google AdSense (for ad revenue)"
echo "   Sign up at: https://www.google.com/adsense"
echo ""
echo "2. Amazon Associates (for affiliate revenue)"
echo "   Sign up at: https://affiliate-program.amazon.com"
echo ""
echo "⚠️  Important: You can skip this for now and"
echo "   add these later, but you won't earn money"
echo "   until you add real IDs."
echo ""
read -p "Do you have your AdSense ID? (y/n): " has_adsense

if [ "$has_adsense" = "y" ]; then
    echo ""
    read -p "Enter your AdSense ID (ca-pub-XXXXXXXX): " adsense_id

    echo "Updating AdSense ID in all files..."
    find generated_sites -name "*.html" -exec sed -i "s/ca-pub-XXXXXXXXXXXXXXXX/$adsense_id/g" {} +
    echo "✅ AdSense ID updated!"
else
    echo ""
    echo "⚠️  Remember to update your AdSense ID later!"
    echo "   Find and replace 'ca-pub-XXXXXXXXXXXXXXXX'"
    echo "   with your real ID in all HTML files."
fi

echo ""
read -p "Do you have your Amazon Associates tag? (y/n): " has_amazon

if [ "$has_amazon" = "y" ]; then
    echo ""
    read -p "Enter your Amazon tag (yourname-20): " amazon_tag

    echo "Updating Amazon tag in all files..."
    find generated_sites -name "*.html" -exec sed -i "s/YOUR-AMAZON-TAG/$amazon_tag/g" {} +
    echo "✅ Amazon tag updated!"
else
    echo ""
    echo "⚠️  Remember to update your Amazon tag later!"
    echo "   Find and replace 'YOUR-AMAZON-TAG'"
    echo "   with your real tag in all HTML files."
fi

echo ""
read -p "Press Enter to continue to deployment..."

# Step 3: Deployment
clear
echo "=========================================="
echo "  Step 3: Deployment"
echo "=========================================="
echo ""
echo "Choose how to deploy your sites:"
echo ""
echo "1) Netlify (Recommended)"
echo "   ✅ Easy one-command deployment"
echo "   ✅ Free SSL and CDN"
echo "   ✅ 100GB bandwidth/month"
echo ""
echo "2) Vercel"
echo "   ✅ Great performance"
echo "   ✅ Free SSL"
echo "   ✅ Simple deployment"
echo ""
echo "3) GitHub Pages"
echo "   ✅ 100% free forever"
echo "   ✅ Unlimited bandwidth"
echo "   ✅ Manual setup required"
echo ""
echo "4) Show me deployment instructions (I'll do it manually)"
echo ""
echo "5) Skip deployment (I'll do it later)"
echo ""
read -p "Enter choice (1-5): " deploy_choice

case $deploy_choice in
    1)
        echo ""
        echo "Checking for Netlify CLI..."
        if ! command -v netlify &> /dev/null; then
            echo "Installing Netlify CLI..."
            npm install -g netlify-cli
        fi

        echo ""
        echo "Logging into Netlify..."
        netlify login

        echo ""
        echo "Deploying sites..."

        for dir in generated_sites/*/; do
            site_name=$(basename "$dir")
            echo ""
            echo "📤 Deploying $site_name..."
            cd "$dir"
            netlify deploy --prod
            cd ../..
        done

        echo ""
        echo "✅ All sites deployed to Netlify!"
        ;;

    2)
        echo ""
        echo "Checking for Vercel CLI..."
        if ! command -v vercel &> /dev/null; then
            echo "Installing Vercel CLI..."
            npm install -g vercel
        fi

        echo ""
        echo "Logging into Vercel..."
        vercel login

        echo ""
        echo "Deploying sites..."

        for dir in generated_sites/*/; do
            site_name=$(basename "$dir")
            echo ""
            echo "📤 Deploying $site_name..."
            cd "$dir"
            vercel --prod
            cd ../..
        done

        echo ""
        echo "✅ All sites deployed to Vercel!"
        ;;

    3)
        echo ""
        echo "=========================================="
        echo "  GitHub Pages Setup Instructions"
        echo "=========================================="
        echo ""
        echo "For each site in generated_sites/:"
        echo ""
        echo "1. Create new repository on GitHub"
        echo "2. Run these commands:"
        echo ""
        echo "   cd generated_sites/SITE_NAME"
        echo "   git init"
        echo "   git add ."
        echo "   git commit -m 'Initial commit'"
        echo "   git branch -M main"
        echo "   git remote add origin YOUR_REPO_URL"
        echo "   git push -u origin main"
        echo ""
        echo "3. Enable Pages in repo Settings > Pages"
        echo ""
        echo "See DEPLOYMENT.md for detailed instructions."
        ;;

    4)
        echo ""
        echo "📖 Opening deployment instructions..."
        echo ""
        echo "See DEPLOYMENT.md for complete instructions."
        ;;

    5)
        echo ""
        echo "⏭️  Skipping deployment."
        echo "   Run './quick-start.sh' again when ready!"
        ;;

    *)
        echo "❌ Invalid choice"
        ;;
esac

# Final steps
clear
echo "=========================================="
echo "  🎉 Setup Complete!"
echo "=========================================="
echo ""
echo "Your niche sites are ready!"
echo ""
echo "📁 Sites location: generated_sites/"
echo ""
echo "Next steps:"
echo ""
echo "1. ✅ Sites generated"
if [ "$has_adsense" = "y" ]; then
    echo "2. ✅ AdSense ID configured"
else
    echo "2. ⏳ Set up AdSense and update ID"
fi
if [ "$has_amazon" = "y" ]; then
    echo "3. ✅ Amazon tag configured"
else
    echo "3. ⏳ Set up Amazon Associates and update tag"
fi
if [ "$deploy_choice" = "1" ] || [ "$deploy_choice" = "2" ]; then
    echo "4. ✅ Sites deployed"
else
    echo "4. ⏳ Deploy your sites"
fi
echo "5. ⏳ Add sites to Google Search Console"
echo "6. ⏳ Submit sitemaps"
echo "7. ⏳ Share on social media"
echo "8. ⏳ Create content calendar"
echo "9. ⏳ Monitor traffic and revenue"
echo ""
echo "=========================================="
echo "  📚 Resources"
echo "=========================================="
echo ""
echo "• Full documentation: README.md"
echo "• Deployment guide: DEPLOYMENT.md"
echo "• Deploy script: ./deploy.sh"
echo ""
echo "=========================================="
echo "  💰 Revenue Expectations"
echo "=========================================="
echo ""
echo "Realistic timeline to $1000/month:"
echo ""
echo "Month 1-3: $0-50    (Building traffic)"
echo "Month 4-6: $50-200  (Growing audience)"
echo "Month 7-12: $200-1000+ (Scaling up)"
echo ""
echo "Success requires:"
echo "  • Consistent content creation"
echo "  • SEO optimization"
echo "  • Social media promotion"
echo "  • Patience (traffic takes time!)"
echo ""
echo "=========================================="
echo ""
echo "Ready to build your passive income empire?"
echo "Go create amazing content! 🚀"
echo ""
