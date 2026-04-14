// AI Assistant Widget
(function() {
    // Create AI widget elements
    function createAIWidget() {
        const widgetDiv = document.createElement('div');
        widgetDiv.className = 'ai-widget';
        widgetDiv.innerHTML = `
            <div class="ai-icon" id="aiIcon">
                🤖
            </div>
            <div class="ai-panel" id="aiPanel" style="display: none;">
                <div class="ai-header">
                    <span>🤖 AI Assistant</span>
                    <button id="closeAIPanel">&times;</button>
                </div>
                <div class="ai-content">
                    <p><strong>Hello! I'm your AI Assistant.</strong></p>
                    <p>This is a <strong>Customer Management System</strong> that stores customers with their contact details in a database.</p>
                    <p>Each customer has an ID, name, surname, and two contact numbers (Cell & Next of Kin).</p>
                    <div class="context-tip" id="contextTip">
                        Loading context...
                    </div>
                    <p style="margin-top: 12px; font-size: 0.85rem; color: #718096;">💡 Tip: Use the menu to add or retrieve customers.</p>
                </div>
            </div>
        `;
        document.body.appendChild(widgetDiv);
        
        const icon = document.getElementById('aiIcon');
        const panel = document.getElementById('aiPanel');
        const closeBtn = document.getElementById('closeAIPanel');
        
        icon.addEventListener('click', () => {
            if (panel.style.display === 'none' || panel.style.display === '') {
                panel.style.display = 'block';
                updateContextualTip();
            } else {
                panel.style.display = 'none';
            }
        });
        
        closeBtn.addEventListener('click', () => {
            panel.style.display = 'none';
        });
        
        // Close panel when clicking outside (optional)
        document.addEventListener('click', (event) => {
            if (!widgetDiv.contains(event.target) && panel.style.display === 'block') {
                panel.style.display = 'none';
            }
        });
    }
    
    // Update the tip based on current page
    function updateContextualTip() {
        const tipDiv = document.getElementById('contextTip');
        if (!tipDiv) return;
        
        const path = window.location.pathname;
        let tip = '';
        
        if (path.includes('menu.jsp')) {
            tip = '📋 On the Menu page: Choose to add a new customer or retrieve all customers from the database.';
        } else if (path.includes('add_customer.jsp')) {
            tip = '➕ Adding a customer: Fill in all fields. The system will store the customer and two contacts in the database.';
        } else if (path.includes('find_customer.jsp')) {
            tip = '🔍 Retrieving customers: Click the button to fetch and display all customers saved in the database.';
        } else if (path.includes('add_customer_outcome.jsp')) {
            tip = '✅ Success! The customer has been added to the database. You can now view them or add more.';
        } else if (path.includes('get_customers_outcome.jsp')) {
            tip = '📋 Here is the full list of customers from the database. Each customer shows both contact numbers.';
        } else if (path.includes('index.html')) {
            tip = '🏠 Welcome! This app helps you manage customer records. Click "here" to go to the menu and start.';
        } else {
            tip = '💡 Use the menu to add customers or view all stored records. Every customer has two contact numbers.';
        }
        
        tipDiv.innerHTML = `🧠 <strong>Context Tip:</strong><br>${tip}`;
    }
    
    // Initialize widget after DOM loads
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', createAIWidget);
    } else {
        createAIWidget();
    }
})();