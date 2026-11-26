using System.ComponentModel.Design;
using System.Reflection.Emit;

namespace HasieraHutsik
{
    public class BegiztaBaldintza
    {
        public static void Exekutatu()
        {
            Console.WriteLine("***** BEGIZTA/BALDINTZAK ***********");
            Console.Write("Zenbatgarren ariketa nahi duzun egin? Sartu 1-tik 16-ra zenbaki bat:");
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
                case 4:
                    Ariketa4();
                    break;
                case 5:
                    Ariketa5();
                    break;
                case 6:
                    Ariketa6();
                    break;
                case 7:
                    Ariketa7();
                    break;
                
                case 9:
                    Ariketa9();
                    break;
                case 10:
                    Ariketa10();
                    break;
                case 11:
                    Ariketa11();
                    break;
                case 12:
                    Ariketa12();
                    break;
                case 13:
                    Ariketa13();
                    break;
                case 14:
                    Ariketa14();
                    break;
                case 15:
                    Ariketa15();
                    break;
                case 16:
                    Ariketa16();
                    break;
                default:
                    Console.WriteLine(" *****ERAGIKETA EZ ONARTUA *****");
                    break;
            }
        }
        static void Ariketa1()
        {
            int zenbaki1, zenbaki2;

            Console.Write("Sartu lehenengo zenbakia: ");
            zenbaki1 = Convert.ToInt32(Console.ReadLine());

            Console.Write("Sartu bigarren zenbakia: ");
            zenbaki2 = Convert.ToInt32(Console.ReadLine());

            if (zenbaki1 > zenbaki2)
            {
                for (int i = zenbaki1; i >= zenbaki2; i--)
                {
                    Console.WriteLine(i);
                }
            }
            else
            {
                for (int i = zenbaki2; i >= zenbaki1; i--)
                {
                    Console.WriteLine(i);
                }
            }

        }

        static void Ariketa2()
        {
            int ezkutua = 3;
            int zenbakia;

            Console.Write("Asmatu zenbakia: ");
            zenbakia = Convert.ToInt32(Console.ReadLine());

            while (zenbakia != ezkutua)
            {
                Console.Write("Gaizki! Saiatu berriro: ");
                zenbakia = Convert.ToInt32(Console.ReadLine());
            }

            Console.WriteLine("Asmatu duzu!");


        }
        static void Ariketa3()
        {
            int ezkutua = 3;
            int zenbakia;

            do
            {
                Console.Write("Asmatu zenbakia: ");
                zenbakia = Convert.ToInt32(Console.ReadLine());

                if (zenbakia != ezkutua)
                {
                    Console.WriteLine("Gaizki! Saiatu berriro.");
                }

            } while (zenbakia != ezkutua);

            Console.WriteLine("Asmatu duzu!");


        }
        static void Ariketa4()
        {
            int ezkutua = 3;
            int zenbakia;

            do
            {
                Console.Write("Asmatu zenbakia: ");
                zenbakia = Convert.ToInt32(Console.ReadLine());

                if (zenbakia != ezkutua)
                {
                    Console.WriteLine("Gaizki! Saiatu berriro.");
                }



            } while (zenbakia != ezkutua);

            Console.WriteLine("Asmatu duzu!");

        }
        static void Ariketa5()
        {
            Console.WriteLine("Eman hiru zenbakia");
            int zb1 = int.Parse(Console.ReadLine());

            int saiakera = 1;
            int batura = zb1;

            while (zb1 != 3)


            {

                Console.WriteLine($"Gaizki, ez duzu hiru jarri. Jarri duzun zenbakia hau da: {zb1}");
                Console.WriteLine("saiatu berriro");

                zb1 = int.Parse(Console.ReadLine());
                saiakera++;
                batura += zb1;
            }


            Console.WriteLine("Bikain! Hiru jarri duzu.");

            Console.WriteLine($"Hemen zenbat aldiz egin duzun ariketa hau lortzeko: {saiakera}");
            Console.WriteLine($"Hemen probatu dituzun zenbaki guztien batura: {batura}");

        }
        static void Ariketa6()
        {
            int zenbakia;

            Console.WriteLine("Sartu zenbaki bat");
            zenbakia = Convert.ToInt32(Console.ReadLine());

            if (zenbakia < 0)
            {

            }
            else
            {
                for (int i = 0; i <= zenbakia; i++)
                {
                    Console.WriteLine(i);
                }
            }
        }
        static void Ariketa7()
        {
            Console.Write("Sartu nota oso bat (0-10): ");
            int nota = Convert.ToInt32(Console.ReadLine());

            if (nota >= 0 && nota <= 4)
            {
                Console.WriteLine("Gutxi");
            }
            else if (nota == 5)
            {
                Console.WriteLine("Nahikoa");
            }
            else if (nota == 6)
            {
                Console.WriteLine("Ongi");
            }
            else if (nota == 7 || nota == 8)
            {
                Console.WriteLine("Oso ongi");
            }
            else if (nota == 9 || nota == 10)
            {
                Console.WriteLine("Bikain");
            }
            else
            {
                Console.WriteLine("Notak ez du balio.");
            }
        }
        
       


        
        static void Ariketa9()
        {
            Console.Write("Sartu DNI-ko 8 zenbakiak: ");
            int zenbakia = Convert.ToInt32(Console.ReadLine());

            int resto = zenbakia % 23;
            char letra;

            switch (zenbakia)
            {
                case 0: letra = 'T'; break;
                case 1: letra = 'R'; break;
                case 2: letra = 'W'; break;
                case 3: letra = 'A'; break;
                case 4: letra = 'G'; break;
                case 5: letra = 'M'; break;
                case 6: letra = 'Y'; break;
                case 7: letra = 'F'; break;
                case 8: letra = 'P'; break;
                case 9: letra = 'D'; break;
                case 10: letra = 'X'; break;
                case 11: letra = 'B'; break;
                case 12: letra = 'N'; break;
                case 13: letra = 'J'; break;
                case 14: letra = 'Z'; break;
                case 15: letra = 'S'; break;
                case 16: letra = 'Q'; break;
                case 17: letra = 'V'; break;
                case 18: letra = 'H'; break;
                case 19: letra = 'L'; break;
                case 20: letra = 'C'; break;
                case 21: letra = 'K'; break;
                case 22: letra = 'E'; break;
                default: letra = '?'; break;
            }

            Console.WriteLine("DNI-aren letra da: " + letra);
            Console.WriteLine("DNI osoa: " + zenbakia + letra);
        }

        static void Ariketa10()
        {

        }

        static void Ariketa11()
        {

            int zenbakia;

            do
            {
                Console.Write("Sartu 1 eta 10 arteko zenbaki bat: ");
                zenbakia = int.Parse(Console.ReadLine());

                if (zenbakia < 1 || zenbakia > 10)
                {
                    Console.WriteLine("Errorea: zenbakiak 1 eta 10 artean egon behar du.");
                }

            } while (zenbakia < 1 || zenbakia > 10);

            Console.WriteLine("\n" + zenbakia + " zenbakiaren biderketa taula:");

            for (int i = 1; i <= 10; i++)
            {
                Console.WriteLine(zenbakia + " x " + i + " = " + (zenbakia * i));
            }
        }
        static void Ariketa12()
        {
            Console.Write("Sartu zenbaki bat:");
            int n = int.Parse(Console.ReadLine());

            long faktoriala = 1;

            Console.Write(n + "! = ");

            for (int i = n; i >= 1; i--)
            {
                faktoriala *= i;

                Console.WriteLine(i);

                if (i > 1)
                {
                    Console.Write("x");
                }
            }

            Console.WriteLine(" = " + faktoriala);
            
        }
        static void Ariketa13()
        {
            for (int i = 1; i <= 10; i++)
            {
                Console.WriteLine("\n" + i, " taula:");

                for (int j = 1; j <= 10; j++)
                {
                    Console.WriteLine(i + " x " + j + " = " + (i * j));
                }
            }
        }

            static void Ariketa14()
            {
                Console.Write("Sartu zenbaki bat: ");
                int zenbaki = int.Parse(Console.ReadLine());
                int berreketa=1;
                int emaitza = 0;
               
                do
                {
                    emaitza = berreketa * berreketa;
                    Console.WriteLine(berreketa + " x " + berreketa + " = " + emaitza);
                    emaitza = berreketa * berreketa;
                    berreketa++;
                }  while (emaitza < zenbaki); 
                
            }

            
            static void Ariketa15()
            {
            int aukera = 1;
            int zenbaki1;
            int zenbaki2;

            while (aukera != 0)
            {
                Console.WriteLine("Aukeratu eragiketa bat:");
                Console.WriteLine("1. Batuketa");
                Console.WriteLine("2. Kenketa");
                Console.WriteLine("3. Zatiketa");
                Console.WriteLine("4. Biderketa");
                Console.WriteLine("0. IRTEN");

                aukera = int.Parse(Console.ReadLine());

                if (aukera != 0)
                {
                    Console.WriteLine("Sartu lehenengo zenbakia:");
                    zenbaki1 = int.Parse(Console.ReadLine());

                    Console.WriteLine("Sartu bigarren zenbakia:");
                    zenbaki2 = int.Parse(Console.ReadLine());

                    switch (aukera)
                    {
                        case 1:
                            Console.WriteLine("Emaitza: " + (zenbaki1 + zenbaki2));
                            break;
                            
                        case 2:
                            Console.WriteLine("Emaitza: " + (zenbaki1 - zenbaki2));
                            break;

                        case 3:
                            Console.WriteLine("Emaitza: " + (zenbaki1 / zenbaki2));
                            break;
                            
                        case 4:
                            Console.WriteLine("Emaitza: " + (zenbaki1 * zenbaki2));
                            break;

                        default:
                            Console.WriteLine("Aukera okerra");
                            break;
                    }
                }  
            }
        }

            static void Ariketa16()
            {
                Console.Write("Sartu zenbaki bat: ");
                int zenbakia = int.Parse(Console.ReadLine());

                for (int i = 1; i <= zenbakia; i++) 
            {
                if (zenbakia % i == 0)
                {
                    Console.WriteLine(i);
                }
            }
        }
        }

    } 
