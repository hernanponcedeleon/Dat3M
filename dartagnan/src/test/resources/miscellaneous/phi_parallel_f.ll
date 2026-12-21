; Phi nodes at the start of a block are evaluated in parallel (LLVM LangRef).
; The back edge swaps %a and %b and rotates %x, %y, %z.
; Asserts the wrong, sequential result (b=1, z=1); must fail.
define i32 @main() {
entry:
  br label %loop

loop:
  %a = phi i32 [ 0, %entry ], [ %b, %loop ]
  %b = phi i32 [ 1, %entry ], [ %a, %loop ]
  %x = phi i32 [ 0, %entry ], [ %y, %loop ]
  %y = phi i32 [ 1, %entry ], [ %z, %loop ]
  %z = phi i32 [ 2, %entry ], [ %x, %loop ]
  %i = phi i32 [ 0, %entry ], [ %i.next, %loop ]
  %i.next = add i32 %i, 1
  %done = icmp eq i32 %i.next, 2
  br i1 %done, label %exit, label %loop

exit:
  %ok.a = icmp eq i32 %a, 1
  %ok.b = icmp eq i32 %b, 1
  %ok.x = icmp eq i32 %x, 1
  %ok.y = icmp eq i32 %y, 2
  %ok.z = icmp eq i32 %z, 1
  %ok.ab = and i1 %ok.a, %ok.b
  %ok.xy = and i1 %ok.x, %ok.y
  %ok.xyz = and i1 %ok.xy, %ok.z
  %ok = and i1 %ok.ab, %ok.xyz
  %okz = zext i1 %ok to i32
  call void @__VERIFIER_assert(i32 %okz)
  ret i32 0
}

declare void @__VERIFIER_assert(i32)
