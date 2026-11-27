""" CS340 Python CRUD Assignment Template File
-- Name:  Bailey Delker
-- Citation for the following code: Template provided by CS340 @ OSU. Queries written by Bailey Delker.
-- AI use: Claude (Anthropic) was used to ensure that update_cert was implemented correctly due to previous errors..
--   Prompts: pasted the update_cert template stub and the assignment spec to be compared against current implemented update_cert method.
--   ALL Other code is hand written and original by Bailey Delker.

-- Your code goes below here
"""

class CertPersonQueries(object):
    """Python app that queries people/cert relationships in bsg_db."""

    def __init__(self, cursor, connection=None):
        self.cursor = cursor
        self.connection = connection

    def _commit(self):
        """Commit if a connection object was provided."""
        if self.connection is not None:
            self.connection.commit()

    def get_all_people_cert(self, mode="byc"):
        """
        Join people fname, lname with certs through bsg_cert_people.
        If mode is by person (byp): output columns are (*fname, lname, cert).
        If mode is by cert (byc): output columns are (cert*, fname, lname).
        Default is byc. *Orderby.
        """

        # Default: by cert, ordered by cert title
        columns = "bsg_cert.title, bsg_people.fname, bsg_people.lname"
        order_by = "bsg_cert.title"

        if mode == "byp":
            columns = "bsg_people.fname, bsg_people.lname, bsg_cert.title"
            order_by = "bsg_people.fname"

        query = f"""SELECT {columns} FROM bsg_people
                    INNER JOIN bsg_cert_people ON bsg_cert_people.pid = bsg_people.id
                    INNER JOIN bsg_cert ON bsg_cert.id = bsg_cert_people.cid
                    ORDER BY {order_by};"""

        self.cursor.execute(query)
        return self.cursor.fetchall()

    def cnt_cert_person(self, mode="byc"):
        """
        Count certifications grouped by person (byp) -output *fname, lname, count
        Or count people grouped by certificate (byc) -output *cert, count
        Default is byc. *Orderby.
        """

        # Default: count people per cert, ordered by cert title
        query = """SELECT bsg_cert.title, COUNT(bsg_cert_people.pid) AS count FROM bsg_cert
                   LEFT JOIN bsg_cert_people ON bsg_cert_people.cid = bsg_cert.id
                   GROUP BY bsg_cert.id, bsg_cert.title
                   ORDER BY bsg_cert.title;"""

        if mode == "byp":
            # Count the joined cid (not people.id) so people with no certs show 0
            query = """SELECT bsg_people.fname, bsg_people.lname, COUNT(bsg_cert_people.cid) AS count
                       FROM bsg_people
                       LEFT JOIN bsg_cert_people ON bsg_cert_people.pid = bsg_people.id
                       GROUP BY bsg_people.id, bsg_people.fname, bsg_people.lname
                       ORDER BY bsg_people.fname;"""

        self.cursor.execute(query)
        return self.cursor.fetchall()

    def add_cert_person(self, c=None, p=None):
        """Insert cert-person pair into bsg_cert_people."""
        query = """INSERT INTO bsg_cert_people (cid, pid) VALUES (%s, %s)"""

        self.cursor.execute(query, (c, p))
        self._commit()
        return self.cursor.rowcount

    def update_cert(self, c=None, p=None):
        """
        Update the cert assignment for a given person.
        """
        query = """UPDATE bsg_cert_people SET cid=%s WHERE pid=%s"""

        self.cursor.execute(query, (c, p))
        self._commit()
        return self.cursor.rowcount

    def delete_cert(self, c=None, p=None):
        """Delete one cert-person relationship."""
        query = """DELETE FROM bsg_cert_people WHERE cid=%s AND pid=%s"""

        self.cursor.execute(query, (c, p))
        self._commit()
        return self.cursor.rowcount