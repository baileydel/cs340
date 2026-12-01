# CS340 Project Step 4 Draft
# Group 47: Bailey Delker, Josh Paredez
# Bill's PC Storage Network

# Citations:
# All work in this project is our own original work and ideas, no AI was used.

from main import PokedexQueries

db = PokedexQueries()

# Function for formatting a single row
def format_row(row):
    values = [str(value).ljust(15) for value in row]
    return ' | '.join(values)

# Function for formatting responses
def show(data):
    if data is None:
        print("Unable to retrieve data due to database error.\n")
        return 
    
    header = format_row(db.get_column_names())

    # Print headers
    print(header)
    print('-' * len(header))

    if not data: 
        print("No records found.\n")
        return 
    
    for row in data:
        print(format_row(row))
    print()

def show_update_result(result):
    """
    Helper function to improve update result readability for testing. 
    """
    if result == 1:
        print("Entry successfully updated.\n")
    elif result == 0:
        print("No matching Pokedex entry found.\n")
    elif result == 2:
        print("Entry already has the requested status.\n")
    elif result == -1:
        print("Database error.\n")
    else:
        print(f'Unexpected update result: {result}\n')

try: 
    # Reset the database at start
    db.reset_database();

    print("Show all Trainers and Their Home Town")
    show(db.get_all_trainers())

    print("Show Boxes Associated with Trainer and Their Pokemon Count")
    show(db.get_all_boxes())

    print("List all Pokemon")
    show(db.get_all_pokemon())

    print('List all Species of Pokemon and Their Types')
    show(db.get_all_species())

    print('List all PokedexEntries by Trainer')
    show(db.get_all_pokedex_entries('byt'))

    print('List all PokedexEntries by Species')
    show(db.get_all_pokedex_entries('bys'))

    print('Total Pokedex Entries by Trainer')
    show(db.get_pokedex_count_by_trainer('byt'))

    print('Total Trainers with Entries for Each Species')
    show(db.get_pokedex_count_by_trainer('bys'))

    # Look up IDs by name instead of hard-coding them
    ash = db.get_trainer_id('Ash')
    onix = db.get_species_id('Onix')
    pikachu = db.get_species_id('Pikachu')

    if None in (ash, onix, pikachu):
        raise SystemExit('Sample data not found. Import DDL.sql before running.')

    print('--- INSERT, UPDATE, DELETE ---\n')

    # Trainer Ash sees the Species Onix
    print('Ash Sees an Onix')
    rows_updated = db.add_pokedex_entry(ash, onix, 'seen')
    show(db.get_all_pokedex_entries('byt'))
    print(f'Rows Affected: {rows_updated}\n')

    # Ash already has an Onix entry with status 'seen'
    print('Update Pokedex entry to its existing status')
    rows_updated = db.update_pokedex_entry(ash, onix, 'seen')
    show_update_result(rows_updated)

    # Trainer Ash catches the Species Onix
    print('Ash catches an Onix')
    rows_updated = db.update_pokedex_entry(ash, onix, 'caught')
    show_update_result(rows_updated)
    show(db.get_all_pokedex_entries('byt'))

    # Trainer Ash forgets the Species Onix.
    print('Ash forgets about an Onix')
    rows_updated = db.delete_pokedex_entry(ash, onix)
    show(db.get_all_pokedex_entries('byt'))
    print(f'Rows Affected: {rows_updated}\n')

    print('--- INVALID OPERATIONS ---\n')

    # Ash no longer has an Onix entry, so no rows change
    print('Update an entry that does not exist')
    rows_updated = db.update_pokedex_entry(ash, onix, 'seen')
    show_update_result(rows_updated)

    print('Delete an entry that does not exist')
    rows_updated = db.delete_pokedex_entry(ash, onix)
    print(f'Rows Affected: {rows_updated}\n')

    # Ash already has a Pikachu entry, so the unique (trainerID, speciesID) constraint blocks a duplicate
    print('Add a duplicate entry')
    rows_updated = db.add_pokedex_entry(ash, pikachu, 'seen')
    print(f'Rows Affected: {rows_updated}\n')

    print('Update an entry to an invalid status')
    rows_updated = db.update_pokedex_entry(ash, pikachu, 'released')
    show_update_result(rows_updated)

    print('Delete using an invalid trainerID')
    rows_updated = db.delete_pokedex_entry(999, pikachu)
    print(f'Rows Affected: {rows_updated}\n')

    print('PokedexEntries After All Operations')
    show(db.get_all_pokedex_entries('byt'))

finally: 
    # Reset the database at end
    db.reset_database();
    db.close_connection()

 