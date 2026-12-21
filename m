Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851150;
	b=tvy5Apmz2+tVJ9oWAoFbhPmRQ/qaTummGlUQQ5F6uu+zVmNJBWspxyrzdaipCe1AsBvE
	 TQSr4GuwCkHaUfGEJu1ObV5TBaBcz+UVDFqV9texndPsTIdqiZHx1SlWb2hJF0gZUjrTK
	 Q4lUvBXxV2zpSH24c1Im1/l5Q+CJ6xOd71fr4nDIcn1uhxLYIwWq5tKvdcU41I5iWjvTe
	 NpGwNV+l1BRC6Ihf9tYVH2hXQKCUpURdPIGEQTmsTbMa8fqIKxaI6gi0mn5lFBZAvtG2y
	 J0EuzNPfv27Zpqg3vOxLwJIGfT+xlz+ZPTD0o2lmISWzlELzWJvCsUyvc2Fjizt4UqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851150;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ho+vKzX8HO2FVgLG0gxgu+QdHrdb/WgyB9+/JQmj22U=;
	b=R48P/Gzbwo8XWEXU/I0ZFKxC8lk2lMrAK6krALXxorqosHzQWRzRjt55L1iPIdcODxVa
	 Vg87FsHQN7rVBlJ4HQJo5NRnbn5Jo1ldYFwqkaXandG0y5TItsV8nzn2axmIQJRpLjH7b
	 qN0W1Bj6DX7FUFLs/ON3dPqg44ty7y227xivI+I1F+nvacy6uxJsWBme4TQvs/kZPSr/x
	 vbENp7tFYzNgAtMFcDVw9t+MKnsJ1W157LjZdv6tls2Q/6fe+W5VPNeswtPZQMdbcYqJO
	 zoJghcB8inK1c4zJ4JKpt12flom5MnymVgBdw9HHvxC3EfmkRHKxXHBqP/KqryYYZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/AHOaBt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1658260A2607
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/AHOaBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801761F000D9;
	Mon, 21 Dec 2026 11:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851149;
	bh=ho+vKzX8HO2FVgLG0gxgu+QdHrdb/WgyB9+/JQmj22U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=D/AHOaBtNe8KmOeXNC6la33/71T818WSulQnDDD+q4LFapFpaQaARlYe9ZFQhjaoA
	 x80UTpjeKuIFVhg2skDgFGCfv3e7KC8aUvLZfaKbD6g5gcrLYzRe/gis3BuGj96VZL
	 VIhiy+5MwYDiwgTEMzr/Y+jHQJkw1mcXT2YsNOhCJxzmb7oMWK2PzSFjR1vJms/mNW
	 sbmv+ElSEYBMSRfb8tIutNUKHxe6Ne/iHd6t8iNzdduzly7+C3h1wPFWp8wqufr22Y
	 bs0jG3AAG3IpBm4PdOOXzEAZ++btZiYz454vee5me5i5WW+S6y3vixDS7ReH/bd3a3
	 W60Wh22/fHjJA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:22 +0100
Subject: [PATCH mptcp-net v7 04/15] selftests: mptcp: join: new ID0 subflow
 from the right IP
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-4-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2604; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=jB+L6FAww5vpsOpixwelfG4sJeTjKN6M+vtbkg0kmBQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI12f89a9HZxzRdJkVRJF7n/MxYwyxu5sRbZdej+ISdd
 pUXsLzuKGVhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmMiyGwz/7DY+fNJTsaXfdc26
 v1PSFk57JphSk/3t6velZyvvrLDziGZkWPOA5cbXH9LHKoMqNXbuuyL47UR1bZFbdKht9kmZpf1
 2PAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In MPTCP, the local address and port used by the initial subflow has the
ID "0". It means that when this address and port are used for some
operations -- e.g. creating a new subflow -- they should be linked to
the ID0, and no other addresses and ports can get this special ID while
the initial IP address and port is used.

Hence, this is not correct here to try to create a subflow with the ID
"0", but from a different IP address. With the commit "mptcp: pm:
userspace: properly handle the ID0 case", this action now returns an
error.

Instead of simply using the right IP address, continue to also use the
wrong one to check that the kernel is correctly not allowing the
creation of an ID0 subflow with the wrong IP address.

While at it, adapt the expected dump: with the commit "mptcp: pm:
userspace: don't dump initial ID0", the initial address is not dumped,
similar to what is being done with the in-kernel PM. So no "extra"
addresses should be printed there.

Fixes: b2e2248f365a ("selftests: mptcp: userspace pm create id 0 subflow")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
A failure with kernels not having the fix is on purpose, like with the
other tests validating a fix.
v5:
 - Check that the creation with the wrong IP fails. (Clashiko)
 - Moved after the patches it depends on, for the bisection.
v7: name the commit linked to the new expected dump. (Clashiko)
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 8ba3b00bf1e4..04011c6ae988 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -4214,10 +4214,16 @@ userspace_tests()
 		wait_event ns2 MPTCP_LIB_EVENT_ESTABLISHED 1
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
-		userspace_pm_add_sf $ns2 10.0.3.2 0
+		# from an IP not linked to ID0: failure expected, no new MPJ
+		print_check "id 0 subflow from another IP"
+		if userspace_pm_add_sf $ns2 10.0.3.2 0 2>/dev/null; then
+			fail_test "unexpected success"
+		else
+			print_ok
+		fi
+		userspace_pm_add_sf $ns2 10.0.1.2 0
 		wait_event ns2 MPTCP_LIB_EVENT_SUB_ESTABLISHED 1
-		userspace_pm_chk_dump_addr "${ns2}" \
-			"id 0 flags subflow 10.0.3.2" "id 0 subflow"
+		userspace_pm_chk_dump_addr "${ns2}" "" "id 0 subflow"
 		chk_join_nr 1 1 1
 		chk_mptcp_info subflows 1 subflows 1
 		chk_subflows_total 2 2

-- 
2.55.0

