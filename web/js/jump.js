function countDown(seconds, url)
{
    var count = document.getElementById("count");
    count.innerHTML=seconds;
    if (seconds == 0)
    {
        window.location.href=url;
    }
    else{
        seconds--;
        setTimeout("countDown("+seconds+", '"+url+"')", 1000);
    }

}
