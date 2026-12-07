val infile = "input.txt" ;

open List;

fun readlist (infile : string) = let 
  val ins = TextIO.openIn infile 
  fun loop ins = 
   case TextIO.inputLine ins of 
      SOME line => line :: loop ins 
    | NONE      => [] 
in 
  loop ins before TextIO.closeIn ins 
end ;

fun weq (a : string, b : string, lenA : int, lenB: int, n : int) = if lenB > lenA then false else if n < lenA andalso n < lenB then (
    let
        val aX = substring(a, n, 1);
        val bX = substring(b, n, 1);
    in
        (*print("aX: " ^ aX ^ ", bX: " ^ bX ^ "\n");*)
        if aX="?" orelse bX = "?" orelse aX=bX then weq(a, b, lenA, lenB, n+1) else false
    end
) else true

fun isChunk (chunk : string, lenChunk : int, barcode : string, lenBarcode : int) = if lenBarcode > 0(*andalso String.isPrefix barcode chunk*) then (
    let
        val subCode = substring(barcode, 0, lenChunk);
        val newCode = substring(barcode, lenChunk, lenBarcode-lenChunk);
        val newCodeLen = size newCode;
        val match = weq(chunk, subCode, lenChunk, lenChunk, 0);
        val matchNewCode = weq(chunk, newCode, lenChunk, newCodeLen, 0); (* when used this way, checks isPrefix *)
    in
        (*print("chunk: " ^ chunk ^ "\n");
        print("subcode: " ^ subCode ^ "\n");
        print("newcode: " ^ newCode ^ "\n");*)
        if match andalso (* if newCode is a prefix of chunk, either catches overrun or vacuously true *) matchNewCode then true else if match then isChunk(chunk, lenChunk, newCode, newCodeLen) else false
    end
) else if chunk = barcode then true else false


fun scan (barcode : string, n : int, len : int) = if n < len then (
    let
        val substr = substring(barcode, 0, n);
        val substrLen = size substr;
    in
        (*print("substr: " ^ substr ^ ", barcode: " ^ barcode ^ "\n");*)
        if isChunk(substr, substrLen, barcode, len) then n else scan(barcode, n+1, len)
    end
) else 0


fun process (data : string list, n : int, len : int, count : int) = if n < len then (
    let
        val str = sub(data, n);
        val strLen = size str;
        val trimmed = substring(str, 0, strLen-1);
        val res = scan(trimmed, 1, strLen-1);
    in 
        print(trimmed ^ " " ^ Int.toString res ^ "\n");
        process(data, n+1, len, count + res)
    end
) else count

val data = readlist(infile);
val nLines = length data;
process(data, 0, nLines, 0);
