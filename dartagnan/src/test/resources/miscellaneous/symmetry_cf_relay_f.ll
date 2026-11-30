; ModuleID = 'benchmarks/miscellaneous/symmetry_cf_relay_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_cf_relay_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@y = global i32 0, align 4, !dbg !24
@__func__.worker = private unnamed_addr constant [7 x i8] c"worker\00", align 1, !dbg !7
@.str = private unnamed_addr constant [22 x i8] c"symmetry_cf_relay_f.c\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [21 x i8] c"atomic_load(&y) == 0\00", align 1, !dbg !19
@flag = global i32 0, align 4, !dbg !30
@ack = global i32 0, align 4, !dbg !32

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !41 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !45, !DIExpression(), !46)
  %6 = load atomic i32, ptr @x seq_cst, align 4, !dbg !47
  store i32 %6, ptr %3, align 4, !dbg !47
  %7 = load i32, ptr %3, align 4, !dbg !47
  %8 = icmp eq i32 %7, 0, !dbg !49
  br i1 %8, label %9, label %11, !dbg !49

9:                                                ; preds = %1
  store i32 1, ptr %4, align 4, !dbg !50
  %10 = load i32, ptr %4, align 4, !dbg !50
  store atomic i32 %10, ptr @y seq_cst, align 4, !dbg !50
  br label %23, !dbg !52

11:                                               ; preds = %1
  %12 = load atomic i32, ptr @y seq_cst, align 4, !dbg !53
  store i32 %12, ptr %5, align 4, !dbg !53
  %13 = load i32, ptr %5, align 4, !dbg !53
  %14 = icmp eq i32 %13, 0, !dbg !55
  %15 = xor i1 %14, true, !dbg !56
  %16 = zext i1 %15 to i32, !dbg !56
  %17 = sext i32 %16 to i64, !dbg !56
  %18 = icmp ne i64 %17, 0, !dbg !56
  br i1 %18, label %19, label %21, !dbg !56

19:                                               ; preds = %11
  call void @__assert_rtn(ptr noundef @__func__.worker, ptr noundef @.str, i32 noundef 23, ptr noundef @.str.1) #3, !dbg !56
  unreachable, !dbg !56

20:                                               ; No predecessors!
  br label %22, !dbg !56

21:                                               ; preds = %11
  br label %22, !dbg !56

22:                                               ; preds = %21, %20
  br label %23

23:                                               ; preds = %22, %9
  ret ptr null, !dbg !57
}

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @relay(ptr noundef %0) #0 !dbg !58 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !59, !DIExpression(), !60)
  %6 = load atomic i32, ptr @flag seq_cst, align 4, !dbg !61
  store i32 %6, ptr %3, align 4, !dbg !61
  %7 = load i32, ptr %3, align 4, !dbg !61
  call void @__VERIFIER_assume(i32 noundef %7), !dbg !62
  store i32 1, ptr %4, align 4, !dbg !63
  %8 = load i32, ptr %4, align 4, !dbg !63
  store atomic i32 %8, ptr @x seq_cst, align 4, !dbg !63
  store i32 1, ptr %5, align 4, !dbg !64
  %9 = load i32, ptr %5, align 4, !dbg !64
  store atomic i32 %9, ptr @ack seq_cst, align 4, !dbg !64
  ret ptr null, !dbg !65
}

declare void @__VERIFIER_assume(i32 noundef) #2

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !66 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !69, !DIExpression(), !93)
    #dbg_declare(ptr %3, !94, !DIExpression(), !95)
    #dbg_declare(ptr %4, !96, !DIExpression(), !97)
  %7 = call i32 @pthread_create(ptr noundef %4, ptr noundef null, ptr noundef @relay, ptr noundef null), !dbg !98
  %8 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !99
  store i32 1, ptr %5, align 4, !dbg !100
  %9 = load i32, ptr %5, align 4, !dbg !100
  store atomic i32 %9, ptr @flag seq_cst, align 4, !dbg !100
  %10 = load atomic i32, ptr @ack seq_cst, align 4, !dbg !101
  store i32 %10, ptr %6, align 4, !dbg !101
  %11 = load i32, ptr %6, align 4, !dbg !101
  call void @__VERIFIER_assume(i32 noundef %11), !dbg !102
  %12 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !103
  ret i32 0, !dbg !104
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn }

!llvm.module.flags = !{!34, !35, !36, !37, !38, !39}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!40}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 16, type: !26, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_cf_relay_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "597d43b5913cc7d20b96dffefc74c0dc")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !0, !24, !30, !32}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !3, line: 23, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 56, elements: !12)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 7)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 23, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 176, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 22)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 23, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 168, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 21)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 16, type: !26, isLocal: false, isDefinition: true)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !27, line: 104, baseType: !28)
!27 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!28 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !29)
!29 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "flag", scope: !2, file: !3, line: 16, type: !26, isLocal: false, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "ack", scope: !2, file: !3, line: 16, type: !26, isLocal: false, isDefinition: true)
!34 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!35 = !{i32 7, !"Dwarf Version", i32 5}
!36 = !{i32 2, !"Debug Info Version", i32 3}
!37 = !{i32 8, !"PIC Level", i32 2}
!38 = !{i32 7, !"uwtable", i32 1}
!39 = !{i32 7, !"frame-pointer", i32 4}
!40 = !{!"Homebrew clang version 23.1.0"}
!41 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 18, type: !42, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !44)
!42 = !DISubroutineType(types: !43)
!43 = !{!5, !5}
!44 = !{}
!45 = !DILocalVariable(name: "arg", arg: 1, scope: !41, file: !3, line: 18, type: !5)
!46 = !DILocation(line: 18, column: 20, scope: !41)
!47 = !DILocation(line: 20, column: 9, scope: !48)
!48 = distinct !DILexicalBlock(scope: !41, file: !3, line: 20, column: 9)
!49 = !DILocation(line: 20, column: 25, scope: !48)
!50 = !DILocation(line: 21, column: 9, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !3, line: 20, column: 31)
!52 = !DILocation(line: 22, column: 5, scope: !51)
!53 = !DILocation(line: 23, column: 16, scope: !54)
!54 = distinct !DILexicalBlock(scope: !48, file: !3, line: 22, column: 12)
!55 = !DILocation(line: 23, column: 32, scope: !54)
!56 = !DILocation(line: 23, column: 9, scope: !54)
!57 = !DILocation(line: 25, column: 5, scope: !41)
!58 = distinct !DISubprogram(name: "relay", scope: !3, file: !3, line: 28, type: !42, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !44)
!59 = !DILocalVariable(name: "arg", arg: 1, scope: !58, file: !3, line: 28, type: !5)
!60 = !DILocation(line: 28, column: 19, scope: !58)
!61 = !DILocation(line: 30, column: 23, scope: !58)
!62 = !DILocation(line: 30, column: 5, scope: !58)
!63 = !DILocation(line: 31, column: 5, scope: !58)
!64 = !DILocation(line: 32, column: 5, scope: !58)
!65 = !DILocation(line: 33, column: 5, scope: !58)
!66 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 36, type: !67, scopeLine: 37, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !44)
!67 = !DISubroutineType(types: !68)
!68 = !{!29}
!69 = !DILocalVariable(name: "t1", scope: !66, file: !3, line: 38, type: !70)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !71, line: 31, baseType: !72)
!71 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !73, line: 118, baseType: !74)
!73 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 64)
!75 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !73, line: 103, size: 65536, elements: !76)
!76 = !{!77, !79, !89}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !75, file: !73, line: 104, baseType: !78, size: 64)
!78 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !75, file: !73, line: 105, baseType: !80, size: 64, offset: 64)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !73, line: 57, size: 192, elements: !82)
!82 = !{!83, !87, !88}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !81, file: !73, line: 58, baseType: !84, size: 64)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!85 = !DISubroutineType(types: !86)
!86 = !{null, !5}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !81, file: !73, line: 59, baseType: !5, size: 64, offset: 64)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !81, file: !73, line: 60, baseType: !80, size: 64, offset: 128)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !75, file: !73, line: 106, baseType: !90, size: 65408, offset: 128)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 65408, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 8176)
!93 = !DILocation(line: 38, column: 15, scope: !66)
!94 = !DILocalVariable(name: "t2", scope: !66, file: !3, line: 38, type: !70)
!95 = !DILocation(line: 38, column: 19, scope: !66)
!96 = !DILocalVariable(name: "t3", scope: !66, file: !3, line: 38, type: !70)
!97 = !DILocation(line: 38, column: 23, scope: !66)
!98 = !DILocation(line: 39, column: 5, scope: !66)
!99 = !DILocation(line: 40, column: 5, scope: !66)
!100 = !DILocation(line: 41, column: 5, scope: !66)
!101 = !DILocation(line: 42, column: 23, scope: !66)
!102 = !DILocation(line: 42, column: 5, scope: !66)
!103 = !DILocation(line: 43, column: 5, scope: !66)
!104 = !DILocation(line: 44, column: 5, scope: !66)
