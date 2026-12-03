; ModuleID = 'benchmarks/miscellaneous/symmetry_positive.c'
source_filename = "benchmarks/miscellaneous/symmetry_positive.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@y = global i32 0, align 4, !dbg !7

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !20 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !24, !DIExpression(), !25)
  %3 = call i32 @__VERIFIER_nondet_int(), !dbg !26
  %4 = icmp ne i32 %3, 0, !dbg !26
  br i1 %4, label %5, label %6, !dbg !26

5:                                                ; preds = %1
  store atomic i32 1, ptr @x seq_cst, align 4, !dbg !28
  br label %7, !dbg !30

6:                                                ; preds = %1
  store atomic i32 1, ptr @y seq_cst, align 4, !dbg !31
  br label %7

7:                                                ; preds = %6, %5
  ret ptr null, !dbg !33
}

declare i32 @__VERIFIER_nondet_int() #1

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !34 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !37, !DIExpression(), !62)
    #dbg_declare(ptr %3, !63, !DIExpression(), !64)
  %4 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !65
  %5 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !66
  %6 = load ptr, ptr %2, align 8, !dbg !67
  %7 = call i32 @"\01_pthread_join"(ptr noundef %6, ptr noundef null), !dbg !68
  %8 = load ptr, ptr %3, align 8, !dbg !69
  %9 = call i32 @"\01_pthread_join"(ptr noundef %8, ptr noundef null), !dbg !70
  ret i32 0, !dbg !71
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }

!llvm.module.flags = !{!13, !14, !15, !16, !17, !18}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!19}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 14, type: !9, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_positive.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "244f7b4b140fea142fb11b929fd47fcc")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!0, !7}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 14, type: !9, isLocal: false, isDefinition: true)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !10, line: 104, baseType: !11)
!10 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!11 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !12)
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!14 = !{i32 7, !"Dwarf Version", i32 5}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 8, !"PIC Level", i32 2}
!17 = !{i32 7, !"uwtable", i32 1}
!18 = !{i32 7, !"frame-pointer", i32 4}
!19 = !{!"Homebrew clang version 23.1.0"}
!20 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 16, type: !21, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !23)
!21 = !DISubroutineType(types: !22)
!22 = !{!5, !5}
!23 = !{}
!24 = !DILocalVariable(name: "arg", arg: 1, scope: !20, file: !3, line: 16, type: !5)
!25 = !DILocation(line: 16, column: 20, scope: !20)
!26 = !DILocation(line: 18, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !20, file: !3, line: 18, column: 9)
!28 = !DILocation(line: 19, column: 11, scope: !29)
!29 = distinct !DILexicalBlock(scope: !27, file: !3, line: 18, column: 34)
!30 = !DILocation(line: 20, column: 5, scope: !29)
!31 = !DILocation(line: 21, column: 11, scope: !32)
!32 = distinct !DILexicalBlock(scope: !27, file: !3, line: 20, column: 12)
!33 = !DILocation(line: 23, column: 5, scope: !20)
!34 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 26, type: !35, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !23)
!35 = !DISubroutineType(types: !36)
!36 = !{!12}
!37 = !DILocalVariable(name: "t1", scope: !34, file: !3, line: 28, type: !38)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !39, line: 31, baseType: !40)
!39 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !41, line: 118, baseType: !42)
!41 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !41, line: 103, size: 65536, elements: !44)
!44 = !{!45, !47, !57}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !43, file: !41, line: 104, baseType: !46, size: 64)
!46 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !43, file: !41, line: 105, baseType: !48, size: 64, offset: 64)
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 64)
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !41, line: 57, size: 192, elements: !50)
!50 = !{!51, !55, !56}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !49, file: !41, line: 58, baseType: !52, size: 64)
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!53 = !DISubroutineType(types: !54)
!54 = !{null, !5}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !49, file: !41, line: 59, baseType: !5, size: 64, offset: 64)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !49, file: !41, line: 60, baseType: !48, size: 64, offset: 128)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !43, file: !41, line: 106, baseType: !58, size: 65408, offset: 128)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 65408, elements: !60)
!59 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!60 = !{!61}
!61 = !DISubrange(count: 8176)
!62 = !DILocation(line: 28, column: 15, scope: !34)
!63 = !DILocalVariable(name: "t2", scope: !34, file: !3, line: 28, type: !38)
!64 = !DILocation(line: 28, column: 19, scope: !34)
!65 = !DILocation(line: 29, column: 5, scope: !34)
!66 = !DILocation(line: 30, column: 5, scope: !34)
!67 = !DILocation(line: 31, column: 18, scope: !34)
!68 = !DILocation(line: 31, column: 5, scope: !34)
!69 = !DILocation(line: 32, column: 18, scope: !34)
!70 = !DILocation(line: 32, column: 5, scope: !34)
!71 = !DILocation(line: 33, column: 5, scope: !34)
