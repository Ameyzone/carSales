public class Temparature {
    public static Decimal temp(Decimal fh){
        Decimal Result=(fh-32)*5/9;
        return Result.setScale(2);
    }
}