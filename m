Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616781;
	b=QphBSRMg6vcF9ANw1jOBQFhvdHaEWp8iuN3RBQoWX9E3i0U/Y1iUVb3/DJwOAaE30a5j
	 fWuF6VCytRn5ACmTdE63dl9kUfhO/WjarhTo/Er0v+3A9vKreYaa9c7bkNcPrtss4FlV/
	 oyxonj1O/A+QaCXBo8pk8MDGxzvadMJfY/jcEfmNN6uBKhfYnxPZUPhu7WA60JYkPx3gN
	 H5UYQtW9wZKJlCclEvg5FpqqIOXT4QmN5g11hckUJJwjHhN/7JTY0oVi5fTYqw6d3DXSP
	 YYsSb46jqMbdZO8D+onj56yEIh0kFlW4nZzbjZqbeiP/jk1hV7ta9K7qXRT0jKR6JHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616781;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=K9EPu913gC3ZhkSR7+RLxs1FU9gDxLL7XkYPhpnVijs=;
	b=vpx4lM+9z0lpPOu5niVzW4bbcKeV4MBw0Zy0YuuYUjWH9uBeeqMvsOeP1NME86j3+wXh
	 ZeLw2TuMljOuAJXn2k/S/JvcZ4mEwAkfM7w8CDEJgL9yo8Skzzw3EpMBk2sIVtCBBSZ3z
	 DSlMXH3PxfscXUQlDtsfZNVKqOzJDYMJjW0gkVTcMarfaiJG4jAGFYNu9BE9oaHUlqavE
	 PiTelH7F981pl7/oHzFtnkcMKii72huuJ8IkekVDCdJbZgtrcflByToSWj89XZzu/1NtI
	 N6c1/j4Sr47aZPxt88HZjmy+S4nQZl+G6lF5ptdp9VgFB4lT8jXRqg3w2QEjIIRstkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DF6kAQn5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645F8606A332
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DF6kAQn5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80241F000DD;
	Fri, 18 Dec 2026 17:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616781;
	bh=K9EPu913gC3ZhkSR7+RLxs1FU9gDxLL7XkYPhpnVijs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DF6kAQn5kzjA1UP4enMrQmY867DbLlyoiCdQyGbmFvfxlynFs3PLwdSj31vTv+wkb
	 C27dpLB/b9gtkk0OEdT1YW+4BS+Pjr4r5Ks9BTMbZ+VOUQkLv7Qu4+SltXzTfFClk1
	 cDRrbOylHMx++ao2kY2X+EIWK1I47XPiFv33eUGBEsRQaLtjuYd0Od2wZE+GK8S0h4
	 L/etLKf1aNCVI4+vtDvYSLXOYLQhSTR/T/rdR8/cLGSNJFQ1bEpNOYuv9/6625aHk3
	 +Ccdn+k8xw/Wm29zhFV2UL0OOqHc9l4ul5bTnKq78GjiiIzDHpjrFZl+j4NTTkRi5C
	 t4kz4hj4VwsKw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:17 +0100
Subject: [PATCH mptcp-net v6 04/15] selftests: mptcp: join: new ID0 subflow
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-4-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2488; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=AEk38cGfhQENzYIfSLmrl3+AroDSHwTpDfW/vVrcQFQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS+ov3D5cymnU0G+2/rjVIoV1/3jLQ1ViLGP1Lfo88
 5r+fLrTUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMBHZbIZ/iqKmFSkWv3KunZhk
 JytdGyKz5YrUIu3Ljp7xmxqY/BL9Gf4Xd/eciGnU0ZzL+e70NccJdzljrBomtm37Y/H7lU715gA
 GAA==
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
A failure with kernels not having the fix is on purpose, like with the
other tests validating a fix.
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

