/**
 * Theme Toggle Logic for ACES
 * Handles reading user preference, system preference, and toggling
 * between light and dark modes with a floating animated button.
 */

document.addEventListener("DOMContentLoaded", () => {
    // 1. Inject the Floating Toggle Button HTML if not already present
    // Rather than rewriting all 10 JSP files manually, injecting the button via JS 
    // ensures consistency and less duplicate code in the HTML. 
    // We only need to add <script src="js/theme.js"></script> to the JSPs.
    if (!document.getElementById("theme-toggle-btn")) {
        const toggleBtn = document.createElement("button");
        toggleBtn.id = "theme-toggle-btn";
        toggleBtn.className = "theme-toggle-btn";
        toggleBtn.setAttribute("aria-label", "Toggle Dark Mode");
        // Using inline SVG for light/dark icons
        toggleBtn.innerHTML = `
            <svg class="sun-icon" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="5"></circle><line x1="12" y1="1" x2="12" y2="3"></line><line x1="12" y1="21" x2="12" y2="23"></line><line x1="4.22" y1="4.22" x2="5.64" y2="5.64"></line><line x1="18.36" y1="18.36" x2="19.78" y2="19.78"></line><line x1="1" y1="12" x2="3" y2="12"></line><line x1="21" y1="12" x2="23" y2="12"></line><line x1="4.22" y1="19.78" x2="5.64" y2="18.36"></line><line x1="18.36" y1="5.64" x2="19.78" y2="4.22"></line></svg>
            <svg class="moon-icon" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"></path></svg>
        `;
        document.body.appendChild(toggleBtn);
        
        // Add click listener
        toggleBtn.addEventListener('click', toggleTheme);
    }

    // 2. Determine initial theme
    const storedTheme = localStorage.getItem('aces-theme');
    const systemPrefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
    
    // Set theme based on local storage, or fallback to system preference
    if (storedTheme === 'dark' || (!storedTheme && systemPrefersDark)) {
        document.documentElement.setAttribute('data-theme', 'dark');
    } else {
        document.documentElement.setAttribute('data-theme', 'light');
    }

    // 3. Toggle Function
    function toggleTheme() {
        const currentTheme = document.documentElement.getAttribute('data-theme');
        let newTheme = 'light';
        
        if (currentTheme === 'light') {
            newTheme = 'dark';
        }
        
        document.documentElement.setAttribute('data-theme', newTheme);
        localStorage.setItem('aces-theme', newTheme);
        
        // Subtle animation effect on the card when toggling if available
        const card = document.querySelector('.card');
        if (card) {
            card.style.transition = 'none';
            card.style.opacity = '0.9';
            setTimeout(() => {
                card.style.transition = 'background 0.3s ease, opacity 0.3s ease';
                card.style.opacity = '1';
            }, 10);
        }
    }
});
