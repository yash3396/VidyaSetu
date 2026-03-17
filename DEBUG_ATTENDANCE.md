# Debug Attendance Button Issue

## Steps to Fix:

### 1. Stop the Server
Press `Ctrl+C` in your terminal where the server is running.

### 2. Clear Browser Cache
In your browser:
- Press `Ctrl+Shift+Delete`
- Select "Cached images and files"
- Click "Clear data"

OR simply:
- Press `Ctrl+Shift+R` (hard refresh)

### 3. Restart Server
```bash
node app/src/server.js
```

### 4. Join as Teacher
Make sure you select "Teacher" role before joining:
```
http://localhost:3000
```
- Select "Teacher" radio button
- Enter room name
- Click "Join Room"

### 5. Check in Browser Console
Press `F12` to open console, then type:
```javascript
// Check if button exists
console.log('Button element:', document.getElementById('takeRollCallBtn'));

// Check your role
console.log('My role:', myPeerRole);

// Check if button is visible
const btn = document.getElementById('takeRollCallBtn');
if (btn) {
    console.log('Button display:', window.getComputedStyle(btn).display);
    console.log('Button parent display:', window.getComputedStyle(btn.parentElement).display);
}
```

### 6. Manual Test
If button still not visible, try this in console:
```javascript
// Force show button
const btn = document.getElementById('takeRollCallBtn');
if (btn) {
    btn.style.display = 'block';
    btn.parentElement.style.display = 'block';
    console.log('Button forced visible');
} else {
    console.log('Button element not found in HTML!');
}
```

### 7. Check HTML File
Verify the button exists in the HTML:
```bash
# In terminal
grep -n "takeRollCallBtn" public/views/client.html
```

Should show:
```
370:                                        <button id="takeRollCallBtn">
```

### 8. Check JavaScript File
Verify the button is declared:
```bash
# In terminal
grep -n "takeRollCallBtn" public/js/client.js | head -5
```

Should show multiple lines including:
- Declaration: `const takeRollCallBtn = getId('takeRollCallBtn');`
- Display: `{ element: takeRollCallBtn, display: myPeerRole === 'teacher' }`
- Event: `takeRollCallBtn.addEventListener('click'...`

---

## Common Issues:

### Issue 1: Server Not Restarted
**Solution:** Stop server (Ctrl+C) and restart: `node app/src/server.js`

### Issue 2: Browser Cache
**Solution:** Hard refresh with `Ctrl+Shift+R` or clear cache

### Issue 3: Joined as Student
**Solution:** Leave room, go back, select "Teacher", rejoin

### Issue 4: Role Not Detected
**Check in console:**
```javascript
console.log('Role from URL:', new URLSearchParams(window.location.search).get('role'));
console.log('My peer role:', myPeerRole);
```

Should show: `"teacher"`

### Issue 5: Button Element Missing
If `getElementById('takeRollCallBtn')` returns `null`, the HTML file wasn't updated.

**Solution:** 
1. Check if `public/views/client.html` has the button
2. Restart server
3. Hard refresh browser

---

## Quick Test Command

Run this in browser console after joining as teacher:
```javascript
// Complete diagnostic
console.log('=== ATTENDANCE BUTTON DEBUG ===');
console.log('1. My Role:', myPeerRole);
console.log('2. Button Element:', document.getElementById('takeRollCallBtn'));
console.log('3. Role from URL:', new URLSearchParams(window.location.search).get('role'));
console.log('4. All Peers:', Object.keys(allPeers).length);

const btn = document.getElementById('takeRollCallBtn');
if (btn) {
    console.log('5. Button Display:', window.getComputedStyle(btn).display);
    console.log('6. Parent Display:', window.getComputedStyle(btn.parentElement).display);
    console.log('✅ Button exists in DOM');
} else {
    console.log('❌ Button NOT found in DOM - HTML file not loaded');
}

if (myPeerRole === 'teacher') {
    console.log('✅ You are a teacher');
} else {
    console.log('❌ You are NOT a teacher, role is:', myPeerRole);
}
```

---

## If Still Not Working:

### Option 1: Force Display (Temporary Test)
```javascript
// In browser console
const btn = document.getElementById('takeRollCallBtn');
if (btn) {
    btn.style.display = 'inline-block';
    btn.parentElement.style.display = 'list-item';
    btn.click(); // Test if function works
}
```

### Option 2: Check File Changes
```bash
# Verify files were actually modified
git diff public/views/client.html
git diff public/js/client.js
```

### Option 3: Nuclear Option - Clear Everything
```bash
# Stop server
# Delete node_modules cache (if using nodemon)
rm -rf node_modules/.cache

# Restart
node app/src/server.js
```

Then in browser:
- Close all tabs
- Clear all cache
- Reopen browser
- Go to localhost:3000
- Join as teacher

---

## Expected Result:

When you join as teacher and open the settings panel, you should see:

```
Settings Panel
├── Mute everyone
├── Hide everyone  
├── Eject everyone
├── Take Roll Call      ← This should be visible
├── Lock room
└── Unlock room
```

The button should have:
- Icon: 📋 (clipboard with checkmark)
- Text: "Take Roll Call"
- Click action: Opens dialog with CSV/TXT options
