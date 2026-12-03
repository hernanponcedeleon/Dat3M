; ModuleID = 'benchmarks/miscellaneous/symmetry_co_create_gap_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_co_create_gap_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@y = global i32 0, align 4, !dbg !24
@__func__.worker = private unnamed_addr constant [7 x i8] c"worker\00", align 1, !dbg !7
@.str = private unnamed_addr constant [27 x i8] c"symmetry_co_create_gap_f.c\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [2 x i8] c"0\00", align 1, !dbg !19

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !37 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !41, !DIExpression(), !42)
  %5 = load atomic i32, ptr @x seq_cst, align 4, !dbg !43
  store i32 %5, ptr %3, align 4, !dbg !43
  %6 = load i32, ptr %3, align 4, !dbg !43
  %7 = icmp eq i32 %6, 1, !dbg !45
  br i1 %7, label %8, label %10, !dbg !45

8:                                                ; preds = %1
  store i32 1, ptr %4, align 4, !dbg !46
  %9 = load i32, ptr %4, align 4, !dbg !46
  store atomic i32 %9, ptr @y seq_cst, align 4, !dbg !46
  br label %11, !dbg !48

10:                                               ; preds = %1
  call void @__assert_rtn(ptr noundef @__func__.worker, ptr noundef @.str, i32 noundef 20, ptr noundef @.str.1) #3, !dbg !49
  unreachable, !dbg !49

11:                                               ; preds = %8
  ret ptr null, !dbg !51
}

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !52 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !55, !DIExpression(), !79)
    #dbg_declare(ptr %3, !80, !DIExpression(), !81)
  %5 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !82
  store i32 1, ptr %4, align 4, !dbg !83
  %6 = load i32, ptr %4, align 4, !dbg !83
  store atomic i32 %6, ptr @x seq_cst, align 4, !dbg !83
  %7 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !84
  ret i32 0, !dbg !85
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn }

!llvm.module.flags = !{!30, !31, !32, !33, !34, !35}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!36}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 13, type: !26, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_co_create_gap_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "d6fd4f69165aff15e1716a90e8c7fe88")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !0, !24}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !3, line: 20, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 56, elements: !12)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 7)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 20, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 216, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 27)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 20, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 16, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 2)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 13, type: !26, isLocal: false, isDefinition: true)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !27, line: 104, baseType: !28)
!27 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!28 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !29)
!29 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!30 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!31 = !{i32 7, !"Dwarf Version", i32 5}
!32 = !{i32 2, !"Debug Info Version", i32 3}
!33 = !{i32 8, !"PIC Level", i32 2}
!34 = !{i32 7, !"uwtable", i32 1}
!35 = !{i32 7, !"frame-pointer", i32 4}
!36 = !{!"Homebrew clang version 23.1.0"}
!37 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 15, type: !38, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !40)
!38 = !DISubroutineType(types: !39)
!39 = !{!5, !5}
!40 = !{}
!41 = !DILocalVariable(name: "arg", arg: 1, scope: !37, file: !3, line: 15, type: !5)
!42 = !DILocation(line: 15, column: 20, scope: !37)
!43 = !DILocation(line: 17, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !37, file: !3, line: 17, column: 9)
!45 = !DILocation(line: 17, column: 25, scope: !44)
!46 = !DILocation(line: 18, column: 9, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !3, line: 17, column: 31)
!48 = !DILocation(line: 19, column: 5, scope: !47)
!49 = !DILocation(line: 20, column: 9, scope: !50)
!50 = distinct !DILexicalBlock(scope: !44, file: !3, line: 19, column: 12)
!51 = !DILocation(line: 22, column: 5, scope: !37)
!52 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 25, type: !53, scopeLine: 26, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !40)
!53 = !DISubroutineType(types: !54)
!54 = !{!29}
!55 = !DILocalVariable(name: "t1", scope: !52, file: !3, line: 27, type: !56)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !57, line: 31, baseType: !58)
!57 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !59, line: 118, baseType: !60)
!59 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 64)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !59, line: 103, size: 65536, elements: !62)
!62 = !{!63, !65, !75}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !61, file: !59, line: 104, baseType: !64, size: 64)
!64 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !61, file: !59, line: 105, baseType: !66, size: 64, offset: 64)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !59, line: 57, size: 192, elements: !68)
!68 = !{!69, !73, !74}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !67, file: !59, line: 58, baseType: !70, size: 64)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = !DISubroutineType(types: !72)
!72 = !{null, !5}
!73 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !67, file: !59, line: 59, baseType: !5, size: 64, offset: 64)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !67, file: !59, line: 60, baseType: !66, size: 64, offset: 128)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !61, file: !59, line: 106, baseType: !76, size: 65408, offset: 128)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 65408, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 8176)
!79 = !DILocation(line: 27, column: 15, scope: !52)
!80 = !DILocalVariable(name: "t2", scope: !52, file: !3, line: 27, type: !56)
!81 = !DILocation(line: 27, column: 19, scope: !52)
!82 = !DILocation(line: 28, column: 5, scope: !52)
!83 = !DILocation(line: 29, column: 5, scope: !52)
!84 = !DILocation(line: 30, column: 5, scope: !52)
!85 = !DILocation(line: 31, column: 5, scope: !52)
