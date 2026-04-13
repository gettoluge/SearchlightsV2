window.addEventListener('message', function(event) {
    if (event.data.action === "show") {

        let img = document.getElementById("statusImage");

     
        img.classList.remove("on", "off", "show");

        let audio;
        if (event.data.type === "on") {
            img.src = "extra8_on.png";
            img.classList.add("on");

            audio = new Audio("extra8_on.mp3");
            audio.volume = 1.0;
            audio.play();
        } else {
            img.src = "extra8_off.png";
            img.classList.add("off");

            audio = new Audio("extra8_off.mp3");
            audio.volume = 1.0;
            audio.play();
        }

       
        setTimeout(() => {
            img.classList.add("show");
        }, 50);

    
        setTimeout(() => {
            img.classList.remove("show");
        }, 4000);
    }
});