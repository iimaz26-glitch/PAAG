static void KalkulatuBidumaBalioa()
{
    ErakustiDatuak();
}

static void ErakutsiDatuak()
{
    String[] lerroak = File.ReadAllines("Jokoak.txt");
    Console.WriteLine("Zein bildumari buruzko balioa kalkulatu nahi duzu")
    for (int i =0; i<lerroak.lenght; i++)
    {
        string[] zatiak = lerroak[i].Split("-");
        Console.WriteLine($"{zatiak[0]}{zatiak[1]}{zatiak[2]}{zatiak[3]}{zatiak[4]}{zatiak[5]});
    }

}
KalkulatuBildumaBalioa();