namespace HasieraHutsik{
    public class NireFuntzioak2425{
        public static void Exekutatu(){
            Console.WriteLine("***** NIRE FUNTZIOAK 2425 ***********");
            Console.Write("Zenbatgarren ariketa nahi duzun egin? Sartu 1-tik 5-ra zenbaki bat:");
            int eragiketa = int.Parse(Console.ReadLine());
            switch (eragiketa)
            {
                case 1:
                    Ariketa1();
                    break;
                case 2:
                    Ariketa2();
                    break;
                case 3:
                    Ariketa3();
                    break;
                default:
                    Console.WriteLine("eragiketa desegokia");
                    break;
            }
        }
        static void Ariketa1()
        {
            (int a, int b) = lortuzenbaki();
            int emaitza = Batuketa(a, b);
            imprimatu(emaitza, "");

        }
        static void Ariketa2()
        {
            int zenbakia = lortueragi();
            (int a, int b) = lortuzenbaki();
            int emaitza = eragiketa(a, b, zenbakia);
            imprimatu(emaitza, "");

        }
        static void Ariketa3()
        {
            (int a, int b) = lortuzenbaki();
            int emaitza = Batuketa(a, b);
            while (!bikoitia(emaitza))
            {
                (a, b) = lortuzenbaki();
                emaitza = Batuketa(a, b);
            }
            imprimatu(emaitza, "Orain bai");
        }
        static int Batuketa(int a, int b)
        {
            int batuketa = a + b;
            return batuketa;
        }
        static int eragiketa(int a, int b, int zenbakia)
        {

            switch (zenbakia)
            {
                case 1:
                    return Batuketa(a, b);
                    break;
                case 2:
                    return a - b;
                    break;
                case 3:
                    return a * b;
                    break;
                case 4:
                    return a / b;
                    break;
                default:
                    return 0;

            }

        }
        static void imprimatu(int emaitza, string testua)
        {
            Console.WriteLine(emaitza + " " + testua);
        }
        static int parseatu()
        {
            string a = Console.ReadLine();
            int parseatu = int.Parse(a);
            return parseatu;
        }
        static (int, int) lortuzenbaki()
        {
            Console.WriteLine("Eman zenbaki bat");
            int a = parseatu();
            Console.WriteLine("Eman beste zenbaki bat");
            int b = parseatu();
            return (a, b);

        }
        static int lortueragi()
        {
            Console.WriteLine("Eman 1 eta 4-en arteko zenbaki bat.");
            int zenbakia = parseatu();
            Console.WriteLine(zenbakia);
            return zenbakia;

        }
        static bool bikoitia(int zb)
        {
            if (zb % 2 == 0)
            {
                return true;
            }
            else
            {
                return false;
            }

        }

        static void irten()
        {

        }
    }
}
