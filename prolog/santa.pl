% Facts
reindeer(rudolph).
red_nose(rudolph).

% Rules
weird(X) :- red_nose(X).

% If someone is a child, they love Santa
loves(X, santa) :- child(X).

% Anyone who loves Santa loves all reindeer
loves(X, Y) :- loves(X, santa), reindeer(Y).

% Scrooge does not love weird things
scrooge_not_love_weird(X) :- weird(X), \+ loves(scrooge, X).

% Define child predicate (no child is known)
child(_):- fail.
