; ModuleID = 'benchmarks/miscellaneous/symmetry_co_alloc_flags_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_co_alloc_flags_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@y = global i32 0, align 4, !dbg !0
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !10
@.str = private unnamed_addr constant [28 x i8] c"symmetry_co_alloc_flags_f.c\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [7 x i8] c"y == 0\00", align 1, !dbg !22

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !38 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !42, !DIExpression(), !43)
    #dbg_declare(ptr %3, !44, !DIExpression(), !46)
  %4 = call ptr @pthread_self(), !dbg !47
  %5 = ptrtoint ptr %4 to i64, !dbg !49
  %6 = icmp eq i64 %5, 1, !dbg !50
  br i1 %6, label %7, label %9, !dbg !50

7:                                                ; preds = %1
  %8 = call ptr @calloc(i64 noundef 1, i64 noundef 4) #5, !dbg !51
  store ptr %8, ptr %3, align 8, !dbg !53
  br label %11, !dbg !54

9:                                                ; preds = %1
  %10 = call ptr @malloc(i64 noundef 4) #6, !dbg !55
  store ptr %10, ptr %3, align 8, !dbg !57
  br label %11

11:                                               ; preds = %9, %7
  %12 = load ptr, ptr %3, align 8, !dbg !58
  %13 = load i32, ptr %12, align 4, !dbg !60
  %14 = icmp ne i32 %13, 0, !dbg !61
  br i1 %14, label %15, label %16, !dbg !61

15:                                               ; preds = %11
  store atomic i32 1, ptr @y seq_cst, align 4, !dbg !62
  br label %16, !dbg !64

16:                                               ; preds = %15, %11
  ret ptr null, !dbg !65
}

declare ptr @pthread_self() #1

; Function Attrs: allocsize(0,1)
declare ptr @calloc(i64 noundef, i64 noundef) #2

; Function Attrs: allocsize(0)
declare ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !66 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !69, !DIExpression(), !93)
    #dbg_declare(ptr %3, !94, !DIExpression(), !95)
  %4 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !96
  %5 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !97
  %6 = load ptr, ptr %2, align 8, !dbg !98
  %7 = call i32 @"\01_pthread_join"(ptr noundef %6, ptr noundef null), !dbg !99
  %8 = load ptr, ptr %3, align 8, !dbg !100
  %9 = call i32 @"\01_pthread_join"(ptr noundef %8, ptr noundef null), !dbg !101
  %10 = load atomic i32, ptr @y seq_cst, align 4, !dbg !102
  %11 = icmp eq i32 %10, 0, !dbg !103
  %12 = xor i1 %11, true, !dbg !104
  %13 = zext i1 %12 to i32, !dbg !104
  %14 = sext i32 %13 to i64, !dbg !104
  %15 = icmp ne i64 %14, 0, !dbg !104
  br i1 %15, label %16, label %18, !dbg !104

16:                                               ; preds = %0
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 42, ptr noundef @.str.1) #7, !dbg !104
  unreachable, !dbg !104

17:                                               ; No predecessors!
  br label %19, !dbg !104

18:                                               ; preds = %0
  br label %19, !dbg !104

19:                                               ; preds = %18, %17
  ret i32 0, !dbg !105
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #4

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { allocsize(0,1) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { allocsize(0) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #4 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #5 = { allocsize(0,1) }
attributes #6 = { allocsize(0) }
attributes #7 = { cold noreturn }

!llvm.module.flags = !{!31, !32, !33, !34, !35, !36}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!37}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 18, type: !27, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !9, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_co_alloc_flags_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "74df00073ac67c80f3156073c718da07")
!4 = !{!5, !8}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !6, line: 34, baseType: !7)
!6 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_types/_uintptr_t.h", directory: "", checksumkind: CSK_MD5, checksum: "e70ae655dd1b9d4ae0b1dcc073f5b7e4")
!7 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!9 = !{!10, !17, !22, !0}
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression())
!11 = distinct !DIGlobalVariable(scope: null, file: !3, line: 42, type: !12, isLocal: true, isDefinition: true)
!12 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 40, elements: !15)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !{!16}
!16 = !DISubrange(count: 5)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !3, line: 42, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 224, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 28)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !3, line: 42, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 56, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 7)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !28, line: 104, baseType: !29)
!28 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!29 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !30)
!30 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!31 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!32 = !{i32 7, !"Dwarf Version", i32 5}
!33 = !{i32 2, !"Debug Info Version", i32 3}
!34 = !{i32 8, !"PIC Level", i32 2}
!35 = !{i32 7, !"uwtable", i32 1}
!36 = !{i32 7, !"frame-pointer", i32 4}
!37 = !{!"Homebrew clang version 23.1.0"}
!38 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 20, type: !39, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !41)
!39 = !DISubroutineType(types: !40)
!40 = !{!8, !8}
!41 = !{}
!42 = !DILocalVariable(name: "arg", arg: 1, scope: !38, file: !3, line: 20, type: !8)
!43 = !DILocation(line: 20, column: 20, scope: !38)
!44 = !DILocalVariable(name: "p", scope: !38, file: !3, line: 22, type: !45)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!46 = !DILocation(line: 22, column: 10, scope: !38)
!47 = !DILocation(line: 23, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !38, file: !3, line: 23, column: 9)
!49 = !DILocation(line: 23, column: 9, scope: !48)
!50 = !DILocation(line: 23, column: 36, scope: !48)
!51 = !DILocation(line: 24, column: 13, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !3, line: 23, column: 42)
!53 = !DILocation(line: 24, column: 11, scope: !52)
!54 = !DILocation(line: 25, column: 5, scope: !52)
!55 = !DILocation(line: 26, column: 13, scope: !56)
!56 = distinct !DILexicalBlock(scope: !48, file: !3, line: 25, column: 12)
!57 = !DILocation(line: 26, column: 11, scope: !56)
!58 = !DILocation(line: 28, column: 10, scope: !59)
!59 = distinct !DILexicalBlock(scope: !38, file: !3, line: 28, column: 9)
!60 = !DILocation(line: 28, column: 9, scope: !59)
!61 = !DILocation(line: 28, column: 12, scope: !59)
!62 = !DILocation(line: 29, column: 11, scope: !63)
!63 = distinct !DILexicalBlock(scope: !59, file: !3, line: 28, column: 18)
!64 = !DILocation(line: 30, column: 5, scope: !63)
!65 = !DILocation(line: 31, column: 5, scope: !38)
!66 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 34, type: !67, scopeLine: 35, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !41)
!67 = !DISubroutineType(types: !68)
!68 = !{!30}
!69 = !DILocalVariable(name: "t1", scope: !66, file: !3, line: 36, type: !70)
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
!86 = !{null, !8}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !81, file: !73, line: 59, baseType: !8, size: 64, offset: 64)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !81, file: !73, line: 60, baseType: !80, size: 64, offset: 128)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !75, file: !73, line: 106, baseType: !90, size: 65408, offset: 128)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 65408, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 8176)
!93 = !DILocation(line: 36, column: 15, scope: !66)
!94 = !DILocalVariable(name: "t2", scope: !66, file: !3, line: 36, type: !70)
!95 = !DILocation(line: 36, column: 19, scope: !66)
!96 = !DILocation(line: 37, column: 5, scope: !66)
!97 = !DILocation(line: 38, column: 5, scope: !66)
!98 = !DILocation(line: 39, column: 18, scope: !66)
!99 = !DILocation(line: 39, column: 5, scope: !66)
!100 = !DILocation(line: 40, column: 18, scope: !66)
!101 = !DILocation(line: 40, column: 5, scope: !66)
!102 = !DILocation(line: 42, column: 12, scope: !66)
!103 = !DILocation(line: 42, column: 14, scope: !66)
!104 = !DILocation(line: 42, column: 5, scope: !66)
!105 = !DILocation(line: 43, column: 5, scope: !66)
