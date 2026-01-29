% Facts

% Marcus is a man
man(marcus).

% Marcus is a Roman
roman(marcus).

% Caesar is a ruler
ruler(caesar).

% Marcus tried to assassinate Caesar
tried_to_assassinate(marcus, caesar).

% Rules

% Every man is a person
people(X) :- man(X).

% If someone tries to assassinate a ruler, then he is not loyal to that ruler
not_loyal(X, Y) :- tried_to_assassinate(X, Y), ruler(Y).

% If a Roman is not loyal to someone, then he hates that person
hates(X, Y) :- roman(X), not_loyal(X, Y).
