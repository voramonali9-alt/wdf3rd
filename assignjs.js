let username=prompt("Enter your name: ","student");
console.log("prompt() returned: " + username);
console.log("type returned by prompt() is: " , typeof username);
if(username===NULL){
    alert("you clicked cancel,enter your username");
}
else{
    username=username.trim();
    if(username===""){
        alert("username cannot be empty,enter your username");
    }
    else{
        alert(`welcome, ${username}`);
    }
}
let age=prompt("Enter your age: ","18");
console.log("prompt() returned: " + age);
console.log("type returned by prompt() is: " , typeof age);
if(age===NULL){
    alert("you clicked cancel,enter your age");

}
else{
    age=age.trim();
    if(age===""){
        alert("age cannot be empty,enter your age");
    }
    else{
        alert(`your age is, ${age}`);
    }
}
let classpercentage=prompt("Enter your class percentage: ","90");
console.log("prompt() returned: " + classpercentage);
console.log("type returned by prompt() is: " , typeof classpercentage); 
if(classpercentage===NULL){
    alert("you clicked cancel,enter your class percentage");
}
else{
    classpercentage=classpercentage.trim();
    if(classpercentage===""){
        alert("class percentage cannot be empty,enter your class percentage");
    }
    else{
        alert(`your class percentage is, ${classpercentage}`);
    }
}
let score=prompt("Enter your score: ","80");
console.log("prompt() returned: " + score);
