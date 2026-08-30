window.onload = function() {
    var articles = document.querySelectorAll("main section article");
    
    for (var i = 0; i < articles.length; i++) {
        var article = articles[i];
        var question = article.querySelector("h3");
        var answer = article.querySelector("p");

        answer.style.display = "none";
        question.style.cursor = "pointer";

        question.onclick = function(e) {
            var clickedQuestion = e.currentTarget;
            var myAnswer = clickedQuestion.nextElementSibling;
            
            if (myAnswer.style.display === "none") {
                myAnswer.style.display = "block";
            } else {
                myAnswer.style.display = "none";
            }
        };
    }
};
