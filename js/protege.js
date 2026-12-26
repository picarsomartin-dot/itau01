(function(){
document.addEventListener('contextmenu',function(e){e.preventDefault();return false});
document.addEventListener('keydown',function(e){var k=e.keyCode||e.which;
if(k===123){e.preventDefault();return false}
if(e.ctrlKey&&e.shiftKey&&(k===73||k===74||k===67)){e.preventDefault();return false}
if(e.ctrlKey&&(k===85||k===83||k===80)){e.preventDefault();return false}
});
document.addEventListener('dragstart',function(e){if(e.target&&e.target.tagName==='IMG')e.preventDefault()});
document.addEventListener('selectstart',function(e){var t=e.target;if(t&&(t.tagName==='INPUT'||(t.closest&&t.closest('.data-value'))))return;e.preventDefault()});
})();
