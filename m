Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110763;
	b=n/kl4mq1yscnsKconC+rcMIrCLRuddrSidv2FH7WT94PbVgiCf2ymu4jAb9mkcsUeCYN
	 Kzb3TlxJsvQrLYEjPACQi6ME1I6xiHuaH5uy6IrBDoYBNKVs40KdKTHc6ZGPUjqe3zJax
	 K9g1DvW2RQjjNHcKozlLW5QCA6/hXCVt4Rb0v2iM+VYaSVQIIGfUIsml+HtrsH6hdr62a
	 SMIecaZtqhWSliMjPV+RIVUK1hZVjH1SHJuXlXJPjuke27FHEbXBpFOdMoYsz6Ja1IHL4
	 fDMfbb14czEvSclCw/FPYoXhgiEW2xQSpKNFTjLhPiiYiUTBCxbu0aTHLLjkwH6Fj7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110763;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UlU5DmKSgvDUAbYlirESsBUNv6MsP4HHjcmaqyRUIa4=;
	b=nWG+LC/W9YX2mBmG9oOW3qD5WMGxh0NO77vuq8HXAU+KYJxEdjQ3UPLkbhoUYPfhz8J9
	 UpOM5fnpm47pgt+K39LojyHGl1U6O1iV2R+0HY9oU+oFp7Mndn8ZPzoEVY3hhc/4iN9Zr
	 3zFXhlT0Jw0W9znpCXq3+b7Tu7qcM56eOAS0F+3Q/6uezjBY1qGuInpx9iac1Gr46j0aR
	 NLhLk95MiFRJrDp6xmoiH4lWC8DnMQy41mDu/5NiKPcNLRbDqKvWksLgpyH8qlCVP9v1d
	 w+1tQqIQ07yver7rmNWb4paBOLQmtWjp2PLx0xV121Vpb014H+FjqJNGlCSH5EWmP6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwxfHyBq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8314C606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwxfHyBq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDDDB1F000DB;
	Thu, 24 Dec 2026 11:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110763;
	bh=UlU5DmKSgvDUAbYlirESsBUNv6MsP4HHjcmaqyRUIa4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jwxfHyBqzuohxnDAg4Rjb1rxZy+9vKvsBMzXe36HtnuZRoIjYJwc3DWH+WacA8k6G
	 LHgYplYlxN0lNs8DyT0afhQQ8MYRdsIlPmUSfjJNWYXJCOmep1SdkCq0swCGS/4TFn
	 uVr2I5omZzAPYppgT3xhwPZ6iM+8KNnPByRcvOcPAM8y/b9uEdGewQsy929EN30GS7
	 qay+NHXJbXT1caKTsTDwWC4iJG9dC09GOvOa6px11ZMyBGzQUaRTOUKJhww46380D/
	 fjbeBQ0JBYZW54Ds+fXDKlrk6qofEfHHJUXcvAljJ/16bBMdQGV7HkN1yY1oq6BTeJ
	 fJblJ4uioAFGg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:11:57 +0100
Subject: [PATCH mptcp-net v9 04/19] selftests: mptcp: join: new ID0 subflow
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-4-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2727; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Xhkp5U8tIlKpMG7JFJLia0WaUem8hcDLaQN+mKLrfZA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/kmHNC3dantrYsP2W3aHtwsrVUzndrx0JPMx+9/Ft
 z7d6nj+u6OUhUGMi0FWTJFFui0yf+bzKt4SLz8LmDmsTCBDGLg4BWAid8IY/meY/5bqvjXlxdcf
 Z5Ydd90ndmBB6el1Bz5G3Pq8ifNA7rtERob23/oX/qgF11z4fr8kW4wzKeflrBUWK7m922dMD2W
 fH8cJAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In MPTCP, the local address and port used by the initial subflow have
the ID "0". It means that when this address and port are used for some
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
The error is not checked with the wrong IP: the command just after only
has a different address, and it has to succeed.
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

