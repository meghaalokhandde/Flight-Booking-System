function toggleNavMenu() {
    var drawer = document.getElementById('navDrawer');
    if (drawer) {
        drawer.classList.toggle('open');
    }
}

function swapCities(fromId, toId, btn) {
    var fromEl = document.getElementById(fromId);
    var toEl = document.getElementById(toId);
    if (fromEl && toEl) {
        var temp = fromEl.value;
        fromEl.value = toEl.value;
        toEl.value = temp;
    }
    if (btn) {
        btn.classList.toggle('rotated');
    }
}