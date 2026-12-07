val infile = "input2.txt" ;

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

fun weq (a : string, b : string, len : int, n : int) = if n < len then (
    let
        val aX = substring(a, n, 1);
        val bX = substring(b, n, 1);
    in
        if aX="?" orelse bX = "?" orelse aX=bX then weq(a, b, len, n+1) else false
    end
) else true

fun matchList (test : string, check : string list, nItems : int, n : int) = if n < nItems then (
    let
        val current = sub(check, n);
        val len = size current;
    in
        if weq(test, current, len, 0) then matchList(test, check, nItems, n+1) else false
    end
) else true

fun pad (input : string, inputLen : int, target : int) = if inputLen = 0 then input else if inputLen < target then pad(input ^ "?", inputLen + 1, target) else input

fun scan (barcode : string, barcodeLen : int, chunkLen : int, i : int, split : string list) = if i*chunkLen < barcodeLen then (
    let
        val subStr = if (i+1)*chunkLen < barcodeLen then substring(barcode, i*chunkLen, chunkLen) else pad(substring(barcode, i*chunkLen, barcodeLen-i*chunkLen), barcodeLen-i*chunkLen, chunkLen);
        val splitLen = length split;
        val newSplit = split @ [subStr];
        val matched = if subStr = "" then true else matchList(subStr, split, splitLen, 0);
    in
        (*print(subStr^"\n");*)
        if matched andalso i*chunkLen >= barcodeLen then chunkLen else if matched then scan (barcode, barcodeLen, chunkLen, i+1, newSplit) else scan (barcode, barcodeLen, chunkLen+1, 0, []) 
    end
) else chunkLen


fun process (data : string list, n : int, len : int, count : int) = if n < len then (
    let
        val str = sub(data, n);
        val strLen = size str;
        val trimmed = substring(str, 0, strLen-1);
        val res = scan(trimmed, strLen-1, 1, 0, []);
    in 
        (*print(trimmed ^ " " ^ Int.toString res ^ "\n");*)
        process(data, n+1, len, count + res)
    end
) else count

val data = readlist(infile);
val nLines = length data;
process(data, 0, nLines, 0);
