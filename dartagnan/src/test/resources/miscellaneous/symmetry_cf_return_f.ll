; ModuleID = 'benchmarks/miscellaneous/symmetry_cf_return_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_cf_return_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@y = global i32 0, align 4, !dbg !24
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !7
@.str = private unnamed_addr constant [23 x i8] c"symmetry_cf_return_f.c\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [40 x i8] c"!(r1 == (void *) 1 && r2 == (void *) 0)\00", align 1, !dbg !19

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !37 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !41, !DIExpression(), !42)
  %4 = call i32 @__VERIFIER_nondet_int(), !dbg !43
  %5 = icmp ne i32 %4, 0, !dbg !43
  br i1 %5, label %6, label %7, !dbg !43

6:                                                ; preds = %1
  store atomic i32 1, ptr @x seq_cst, align 4, !dbg !45
  store ptr inttoptr (i64 1 to ptr), ptr %2, align 8, !dbg !47
  br label %8, !dbg !47

7:                                                ; preds = %1
  store atomic i32 1, ptr @y seq_cst, align 4, !dbg !48
  store ptr null, ptr %2, align 8, !dbg !50
  br label %8, !dbg !50

8:                                                ; preds = %7, %6
  %9 = load ptr, ptr %2, align 8, !dbg !51
  ret ptr %9, !dbg !51
}

declare i32 @__VERIFIER_nondet_int() #1

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !52 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !55, !DIExpression(), !79)
    #dbg_declare(ptr %3, !80, !DIExpression(), !81)
    #dbg_declare(ptr %4, !82, !DIExpression(), !83)
    #dbg_declare(ptr %5, !84, !DIExpression(), !85)
  %6 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !86
  %7 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !87
  %8 = load ptr, ptr %2, align 8, !dbg !88
  %9 = call i32 @"\01_pthread_join"(ptr noundef %8, ptr noundef %4), !dbg !89
  %10 = load ptr, ptr %3, align 8, !dbg !90
  %11 = call i32 @"\01_pthread_join"(ptr noundef %10, ptr noundef %5), !dbg !91
  %12 = load ptr, ptr %4, align 8, !dbg !92
  %13 = icmp eq ptr %12, inttoptr (i64 1 to ptr), !dbg !93
  br i1 %13, label %14, label %17, !dbg !94

14:                                               ; preds = %0
  %15 = load ptr, ptr %5, align 8, !dbg !95
  %16 = icmp eq ptr %15, null, !dbg !96
  br label %17

17:                                               ; preds = %14, %0
  %18 = phi i1 [ false, %0 ], [ %16, %14 ], !dbg !97
  %19 = xor i1 %18, true, !dbg !98
  %20 = xor i1 %19, true, !dbg !99
  %21 = zext i1 %20 to i32, !dbg !99
  %22 = sext i32 %21 to i64, !dbg !99
  %23 = icmp ne i64 %22, 0, !dbg !99
  br i1 %23, label %24, label %26, !dbg !99

24:                                               ; preds = %17
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 37, ptr noundef @.str.1) #3, !dbg !99
  unreachable, !dbg !99

25:                                               ; No predecessors!
  br label %27, !dbg !99

26:                                               ; preds = %17
  br label %27, !dbg !99

27:                                               ; preds = %26, %25
  ret i32 0, !dbg !100
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn }

!llvm.module.flags = !{!30, !31, !32, !33, !34, !35}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!36}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 15, type: !26, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_cf_return_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "cfd8319de6bef4a84da544553d904c47")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !0, !24}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !3, line: 37, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 40, elements: !12)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 5)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 37, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 184, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 23)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 37, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 320, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 40)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 15, type: !26, isLocal: false, isDefinition: true)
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
!37 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 17, type: !38, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !40)
!38 = !DISubroutineType(types: !39)
!39 = !{!5, !5}
!40 = !{}
!41 = !DILocalVariable(name: "arg", arg: 1, scope: !37, file: !3, line: 17, type: !5)
!42 = !DILocation(line: 17, column: 20, scope: !37)
!43 = !DILocation(line: 19, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !37, file: !3, line: 19, column: 9)
!45 = !DILocation(line: 20, column: 11, scope: !46)
!46 = distinct !DILexicalBlock(scope: !44, file: !3, line: 19, column: 34)
!47 = !DILocation(line: 21, column: 9, scope: !46)
!48 = !DILocation(line: 23, column: 11, scope: !49)
!49 = distinct !DILexicalBlock(scope: !44, file: !3, line: 22, column: 12)
!50 = !DILocation(line: 24, column: 9, scope: !49)
!51 = !DILocation(line: 26, column: 1, scope: !37)
!52 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 28, type: !53, scopeLine: 29, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !40)
!53 = !DISubroutineType(types: !54)
!54 = !{!29}
!55 = !DILocalVariable(name: "t1", scope: !52, file: !3, line: 30, type: !56)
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
!79 = !DILocation(line: 30, column: 15, scope: !52)
!80 = !DILocalVariable(name: "t2", scope: !52, file: !3, line: 30, type: !56)
!81 = !DILocation(line: 30, column: 19, scope: !52)
!82 = !DILocalVariable(name: "r1", scope: !52, file: !3, line: 31, type: !5)
!83 = !DILocation(line: 31, column: 11, scope: !52)
!84 = !DILocalVariable(name: "r2", scope: !52, file: !3, line: 31, type: !5)
!85 = !DILocation(line: 31, column: 16, scope: !52)
!86 = !DILocation(line: 32, column: 5, scope: !52)
!87 = !DILocation(line: 33, column: 5, scope: !52)
!88 = !DILocation(line: 34, column: 18, scope: !52)
!89 = !DILocation(line: 34, column: 5, scope: !52)
!90 = !DILocation(line: 35, column: 18, scope: !52)
!91 = !DILocation(line: 35, column: 5, scope: !52)
!92 = !DILocation(line: 37, column: 14, scope: !52)
!93 = !DILocation(line: 37, column: 17, scope: !52)
!94 = !DILocation(line: 37, column: 31, scope: !52)
!95 = !DILocation(line: 37, column: 34, scope: !52)
!96 = !DILocation(line: 37, column: 37, scope: !52)
!97 = !DILocation(line: 0, scope: !52)
!98 = !DILocation(line: 37, column: 12, scope: !52)
!99 = !DILocation(line: 37, column: 5, scope: !52)
!100 = !DILocation(line: 38, column: 5, scope: !52)
