<?php

$big_number = 9999999999999;
ini_set('memory_limit', '8G');
ini_set('max_execution_time', '600s');

class Node {
    public int $id;
    public array $neighbors;// = array();
    public int $n;
    public int $to_edge;

    public function __construct(int $id) {
        global $big_number;
        $this->id = $id;
        $this->neighbors = array();
        $this->n = 0;
        $this->to_edge=$big_number;
    }

    public function add_neighbor(int $id) {
        if (!in_array($id, $this->neighbors)) {
            $this->n = array_push($this->neighbors, $id);
        }
    }
}

// Read and parse the graph
$nodes = [];
$fh = fopen('input.txt','r');
while ($line = fgets($fh)) {
  //array_push($lines, $line);
  $split = explode("-", $line);
  $id = (int) $split[0];
  if (!array_key_exists($id, $nodes)) {
    $node = new Node($id);
    $nodes[$id] = $node;
  }
  $neighbors = explode(",", $split[1]);
  foreach ($neighbors as $neighbor) {
    $nodes[$id]->add_neighbor((int) $neighbor);
    if (!array_key_exists((int) $neighbor, $nodes)) {
        $new_node = new Node((int) $neighbor);
        $new_node->add_neighbor($id);
        $nodes[(int) $neighbor] = $new_node;
    } else {
        $nodes[(int) $neighbor]->add_neighbor($id);
    }
  }
}
fclose($fh);

$corners = [];
$edges = [];
foreach ($nodes as $id => $node) {
    if ($node->n == 2) {
        $node->to_edge = 0;
        array_push($corners, $id);
    } elseif ($node->n == 3) {
        $node->to_edge = 0;
        array_push($edges, $id);
    }
}

function inset(array $boundary, array $outside) {
    global $nodes;
    $skip = array_merge($boundary, $outside);
    //print_r($skip);
    $new_boundary = [];
    foreach ($boundary as $id) {
        $node = $nodes[$id];
        foreach ($node->neighbors as $neighbor) {
            //print_r($neighbor);
            //print_r(",");
            if (!in_array($neighbor, $skip)) {
                //print_r($nodes[$neighbor]);
                $nodes[$neighbor]->to_edge = $node->to_edge + 1;
                array_push($new_boundary, $neighbor);
            }
        }
    }
    if (count($new_boundary) > 0) {
        inset($new_boundary, $skip);
    }
}

inset($edges, $corners);

$max_dist = 0;
$center_node = 0;
foreach ($nodes as $id => $node) {
    $d = $node->to_edge;
    if ($d > $max_dist) {
        $max_dist = $d;
        $center_node = $id;
    }
}

?>
<p><?php print_r($nodes[$center_node]); ?></p>
<p><?php print_r($nodes[1]); ?></p>
<p><?php print_r($nodes[2]); ?></p>
<p><?php print_r($nodes[3]); ?></p>
<p><?php print_r($nodes[2026]); ?></p>
<p>length per side: <?php echo(sqrt(count($nodes))); ?></p>

<?php

function expand(int $id, int $depth, int $n, array $skip) {
    global $nodes;
    if ($n > $depth) {
        return;
    }
    $node = $nodes[$id];
    ?><p><?php print_r($node); ?></p><?php
    array_push($skip, $id);
    foreach ($node->neighbors as $neighbor) {
        if (!in_array($neighbor, $skip)) {
            expand($neighbor, $depth, $n+1, $skip);
            array_push($skip, $neighbor);
        }
    }
}


?>
<p>Expansion:</p>
<?php
expand(1, 9, 0, []);


//foreach ($nodes as $id => $node) {
//    $d = $node->to_edge;
//    if ($d == 10) {
//        ?><p><?php print_r($node); ?></p><?php
//    }
//}
//?>

<?php
//$bound = array_merge($edges, $corners);
//$grid = [][];
//$grid[0][0] = $corners[0];
//foreach($bound as $id) {

//}

?>