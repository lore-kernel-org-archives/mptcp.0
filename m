Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421201;
	b=CAaXuOfcOd/HvnD633uMZbDkzxWr0yeEE7bs9jVV+Q0wQKBtju1eQexF4X9IM6tc6I/M
	 a2kE6Ol+9CT2i6Va6OrHBEN2kLb0tFb/MZ86eiG4yqccOjap2BfZIe+NxSwSGzBqi2NaB
	 uqkZoOMMk1W/grrgYTKjyxC050yWv1VqvUbXZPso6nvK3DjUOmL4MWi7s1xJ5lUsLpELT
	 WiZdFnqEWRG50HeP2/COrrUUlBslCP0P2//jkIMdeDFDwtNkO4G+qxj6O5Ef1HMNB2OaA
	 W6QirKt7WDLPhKgZs/gKeKstmWGNjoALgKGhoMciBd/4PcXoCjwsZY2tZnbXgh2Qx4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421201;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VExGdDeNaFVYfR5Nas8catWnM4wL1UUg8oJPCZJeOrg=;
	b=kwsXUsVFpwktYtSkw7HFpeSQ6kjHTIOojxunZttmUB4bUEm7NbTS2qkPZQVddslw+35w
	 v8ExXx6YB1YtW30Ik4VRL9dmFacMcxKrHM/JX19UUtuOLIx6vLnQIHXCvoFVIywK/vMVA
	 VSxIJ//GugOPoqGEstkM+Bm9gNt6MomoK8ep+SGiIaYIKz3hrkeaFoBkOF6wufLqW567T
	 Gq70DgFU0lrEGmB2VEAoNdPRhHM8KNSgeJ9Me3qGAwkmnq2Us2ktf1y7jjGV61AasOV/B
	 1z0VCebB6wds9lzVreuYZ4rJKjbP3GWg9gyztCBBUm7zUCgMCmkbIxNAztaaYmPnMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfKIc5TA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771EF606A321
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfKIc5TA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DB01F01565;
	Wed, 16 Dec 2026 11:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421201;
	bh=VExGdDeNaFVYfR5Nas8catWnM4wL1UUg8oJPCZJeOrg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gfKIc5TA0X8HAHorKgoW00V8XtT08+a/nQodF8o+r3H4eh6Ta5YM6VdEMRaWLlwJ+
	 Lob6QpTCPD1nKwKdMBsyIz7Rsgkdint+qYhBhPtZkUTIHjV8nxvlXURefUxWdGS8xW
	 +Dgm9NpII03/2kGUeALgkVu851gOi+paILChhtoPeHLOshZ71z2FT+rLZ6AqPOi7dc
	 S3xxiEhXhYpxV8jlVGn28ofS7sFIsbeSQ8c+LzJAGgbFOC46I03AUnXW++z/Dg3eyl
	 Bwd3OolM1xvkU1A06NZH5nftO4fiBQmMNqy5NQGKBUpvE8cuhTCxfG6FkFB+9fNJ1k
	 RvuVxyGp1EbUQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:42 +0100
Subject: [PATCH mptcp-net v5 04/12] selftests: mptcp: join: new ID0 subflow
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-4-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2385; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=EuZDJoq9Zenc/Iy88QlPpRJr0vI68mNeyFdWJnCclKo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKjoYo2OW65qIXmySa9sy6VHUZ/8/JzOct04pUZzw9
 f7bI096OkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZyKorhf6z01Em53exFZbOW
 s8s0XL8keZD1639DUZeFryudmtqfeTD8U5kazcvPcfVJYJXgd4GniQ0pl9f2Typb/vPfdFfNZ3s
 D2QA=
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

While at it, fix the dumped address: the initial address is not supposed
to be dumped, similar to what is being done with the in-kernel PM. So no
"extra" addresses should be printed there.

Fixes: b2e2248f365a ("selftests: mptcp: userspace pm create id 0 subflow")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5:
 - Check that the creation with the wrong IP fails. (Clashiko)
 - Moved after the patches it depends on, for the bisection.
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 4c045532f137..165265b628f7 100755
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

