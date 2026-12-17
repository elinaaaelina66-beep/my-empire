/** @type {import('tailwindcss').Config} */
module.exports = {
  darkMode: 'class',
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        burgundy: '#800020',
        'dusty-rose': '#B57EDC',
        'champagne-gold': '#D4A843',
        black: '#0A0A0A'
      },
      fontFamily: {
        default: ['Inter', 'sans-serif'],
        arabic: ['Amiri', 'serif']
      }
    }
  },
  plugins: []
}