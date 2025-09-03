# pragma version 0.4.0

# @license MIT

# Listing favorite numbers
# Listing favorite people and their favorite number

my_favorite_number : public(uint256)
person_list : public(Person[5])
index: public(uint256)
number_list: public(uint256[5])

struct Person:
    favorite_number: uint256
    name: String[100]

name_to_favorite_number: public(HashMap[String[100], uint256])

@deploy
def __init__():
    # Initializing my favorite number as 7 in the constructor
    self.my_favorite_number = 7
    self.index = 0


@external
def store(new_number: uint256):
    self.my_favorite_number = new_number

@external
@view
def retrieve() -> uint256:
    return self.my_favorite_number

@external
def add_person(n: String[100], favorite_number: uint256):
    self.number_list[self.index] = favorite_number
    
    p : Person = Person(favorite_number = favorite_number, name = n)
    self.person_list[self.index] = p

    self.index = self.index + 1

@external
def add_person_at_index(n: String[100], fn: uint256, index: uint256):
    self.number_list[index] = fn
    
    p : Person = Person(favorite_number = fn, name = n)
    self.person_list[index] = p

@external
def add_person_map(n: String[100], fn: uint256):
    self.number_list[self.index] = fn
    
    p : Person = Person(favorite_number = fn, name = n)
    
    self.name_to_favorite_number[n] = fn

    self.index = self.index + 1
