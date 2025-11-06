*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class zcl_earth definition.
    PUBLIC SECTION.
    METHODS start_engine RETURNING VALUE(e_str) type string.
    METHODS leave_orbit RETURNING VALUE(e_str) type string.
ENDCLASS.

class zcl_earth IMPLEMENTATION.
    METHOD start_engine.
        e_str = 'The new shuttle launch count down'.
    ENDMETHOD.
    METHOD leave_orbit.
        e_str = 'Lift off and leaves earth orbit'.
    ENDMETHOD.
ENDCLASS.

class zcl_planet1 definition.
    PUBLIC SECTION.
    METHODS enter_orbit RETURNING VALUE(e_str) type string.
    METHODS leave_orbit RETURNING VALUE(e_str) type string.
ENDCLASS.

class zcl_planet1 IMPLEMENTATION.
     METHOD enter_orbit.
        e_str = 'Enters the orbit of intermediate planet'.
    ENDMETHOD.
    METHOD leave_orbit.
        e_str = 'Leaves the orbit of intermediate planet'.
    ENDMETHOD.
ENDCLASS.

class zcl_mars definition.
PUBLIC SECTION.
    METHODS enter_orbit RETURNING VALUE(e_str) type string.
    METHODS start_explore RETURNING VALUE(e_str) type string.
ENDCLASS.

class zcl_mars IMPLEMENTATION.
METHOD enter_orbit.
        e_str = 'Enters the orbit of Mars'.
    ENDMETHOD.
    METHOD start_explore.
        e_str = 'Hey Roger we found the water'.
    ENDMETHOD.
ENDCLASS.
