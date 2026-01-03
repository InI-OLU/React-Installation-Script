#!/bin/bash
read -p 'Enter your project Name' projName
read -p 'Enter Project Directory i.e where the project is to be installed' installDir
if [[ -z "$installDir" ]]; then
installDir="/mnt/c/Users/agbel/OneDrive/Documents/REACTS PROJECTS"
echo "Using default directory: $installDir"
fi
if [[ -z "$projName" ]]; then 
echo 'Project Name cannot be empty!!'
exit 1
mkdir -p "$installDir"
fi
echo ""
echo "Creating React project: $projName"
echo "Location: $installDir/$projName"
echo ""
cd "$installDir"
if [[ -d "$projName" ]]; then
    echo "Error: Project '$projName' already exists in $installDir"
    exit 1
fi
npm create vite@latest "$projName" -- --template react
cd "$projName"
# Install dependencies
echo ""
echo "Installing dependencies..."
npm install
read -p "Do you want to install Tailwind?(y/n) " tailwindChoice
if [[ "$tailwindChoice" == "y" || "$tailwindChoice" == "Y" ]]; then
    echo "Installing Tailwind CSS..."
    npm install -D tailwindcss postcss autoprefixer
    npx tailwindcss init -p
    
    # Configure Tailwind
 cat > tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}
EOF

 # Update index.css
cat > src/index.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;
EOF
echo "Tailwind CSS configured!"
fi
read -p "Do you want to install react-router?(y/n) " reactRouter
if [[ "$reactRouter" == "y" || "$reactRouter" == "Y" ]]; then
    echo "Installing React Router..."
    npm install react-router-dom
    echo "React Router installed!"
fi
read -p "Start development server now? (y/n): " startNow
if [[ "$startNow" == "y" || "$startNow" == "Y" ]]; then
    npm run dev
fi