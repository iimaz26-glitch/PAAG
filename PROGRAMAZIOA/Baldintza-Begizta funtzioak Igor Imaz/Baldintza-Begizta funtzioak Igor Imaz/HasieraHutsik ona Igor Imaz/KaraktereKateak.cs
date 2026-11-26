namespace HasieraHutsik
{
    public class KaraktereKateak
    {
        public static void Exekutatu()
        {
            Console.WriteLine("***** KARAKTERE KATEAK ***********");
            Console.Write("Zenbatgarren ariketa nahi duzun egin? Sartu 1-tik 7-ra zenbaki bat:");
            int eragiketa = int.Parse(Console.ReadLine());
            switch (eragiketa)
            {
                case 1:
                    KaraktereKate1();
                    break;
                case 2:
                    KaraktereKate2();
                    break;
                case 3:
                    KaraktereKate3();
                    break;
                case 4:
                    KaraktereKate4();
                    break;
                case 5:
                    KaraktereKate5();
                    break;
                case 6:
                    KaraktereKate6();
                    break;
                case 7:
                    KaraktereKate7();
                    break;
                default:
                    Console.WriteLine("Eragiketa desegokia");
                    break;
            }
        }
        static void KaraktereKate1()
        {
            Console.WriteLine("Idatzi lehen esaldia:");
            string esaldia1 = Console.ReadLine();

           
            Console.WriteLine("Idatzi bigarren esaldia:");
            string esaldia2 = Console.ReadLine();

            
            if (esaldia1.Length > esaldia2.Length)
            {
                Console.WriteLine("Esaldi luzeena hau da:");
                Console.WriteLine(esaldia1);
            }
            else if (esaldia2.Length > esaldia1.Length)
            {
                Console.WriteLine("Esaldi luzeena hau da:");
                Console.WriteLine(esaldia2); 
            }
            else
            {
                Console.WriteLine("Bi esaldiak luzera berdina dute");
            }
        }
        
        static void KaraktereKate2()
        {
            Console.WriteLine("Idatzi esaldi bat:");
            string esaldia = Console.ReadLine();

            int hutsuneak = 0;

            foreach (char c in esaldia)
            {
                if (c == ' ')
                {
                    hutsuneak++;
                }
            }

            Console.WriteLine("Esaldiak " + hutsuneak + " hutsune ditu.");
        }
        
        static void KaraktereKate3()
        {
            Console.WriteLine("Idatzi hitz bat:");
            string hitza = Console.ReadLine();

            string alderantziz = "";

            for (int i = hitza.Length - 1; i >= 0; i--)
            {
                alderantziz += hitza[i];
            }

            Console.WriteLine("Alderantziz: " + alderantziz);
        }
        static void KaraktereKate4()
        {
            Console.Write("Sartu izen-abizenak: ");
            string izenAbizenak = Console.ReadLine();

            izenAbizenak = izenAbizenak.ToUpper();

            izenAbizenak = izenAbizenak.Replace("A", "");
            izenAbizenak = izenAbizenak.Replace("E", "");
            izenAbizenak = izenAbizenak.Replace("I", "");
            izenAbizenak = izenAbizenak.Replace("O", "");
            izenAbizenak = izenAbizenak.Replace("U", "");

            Console.WriteLine("Emaitza: " + izenAbizenak);
        }
        static void KaraktereKate5()
        {
            Console.Write("Idatzi esaldi bat: ");
            string esaldia = Console.ReadLine();

            Console.Write("Idatzi hizki bat: ");
            char hizkia = char.Parse(Console.ReadLine());

            int kopurua = 0;

            esaldia = esaldia.ToUpper();
            hizkia = char.ToUpper(hizkia);

            foreach (char c in esaldia)
            {
                if (c == hizkia)
                {
                    kopurua++;
                }
            }

            Console.WriteLine("'" + hizkia + "' hizkia " + kopurua + " aldiz agertzen da.");
        }
        static void KaraktereKate6()
        {
          Console.Write("Idatzi hitz bat: ");
           string hitza = Console.ReadLine();
 
            Console.Write("Sartu n zenbakia: ");
            int n = int.Parse(Console.ReadLine());
 
            for (int i = 0; i < hitza.Length; i += n)
            {
            if (i + n <= hitza.Length)
            {
            Console.Write(hitza.Substring(i, n) + " "); 
            }
            else
            {
            Console.Write(hitza.Substring(i) + " ");
            }
            }
         }
        static void KaraktereKate7()
        {
             
        }

    }
}