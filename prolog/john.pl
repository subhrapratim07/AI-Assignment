% Facts

% Apple is a food
food(apple).

% Vegetable is a food
food(vegetable).

% Anil eats peanuts
eats(anil,peanuts).

% Anil is alive
alive(anil).

% Rules

% Anything that someone eats and is alive is considered food
likes(john, X) :- food(X).

% John likes everything that is food
food(X) :- eats(Y,X),alive(Y).

% John eats everything that Anil eats
eats(john, X) :- eats(anil, X).
