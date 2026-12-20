Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764608;
	b=5oGyn6JxImqNF8e92t/on1OHrvG41McQTluhgwIYguT3nZ9A8mVwVL5cs9nmxFoBfPdx
	 gAeVzuTBFH4O20oM2U6dlSnpug9GwrBai/9o8wpn3I6lacuWXV5aYiZ8ut8lO1DMPdsGa
	 96GAaGQuIinkJ2eeDQwqKayJiCFxEEm+U1XCiA1K08DoBO/nE9x26EZtH0YKwWEiIEoas
	 BIx38wtxCMTR0IiER2RsxzwPkEKg71cJjs0hxZ1GOR4ltcg+x90D1LZtJK8phX2ORDpXj
	 7jt3VeCBZhzfc8b60BbU2UoZb6iZZB+YijVP6xr668SWxHHa8gDfRUa29M33HDnpB7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764608;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BONO1gX/q0f7JDP1wwJ2rbqEnyuWsxrCMheoCC3mz+M=;
	b=lsUZlmxcQImow9oScINkecLn6qA5CpX0E+rbDpo1L/VFwbc/kZHpAceqpk1+LBNmGqBa
	 fXr7TN9JmmaJlRoqrNBbDCN6fHtp+UoW+H5VtUhHpn8+YgyH4hGi+Nn2C9JenRT3Sw7vT
	 XYdLOqV3Lvr6K/UeDClmvmBFHrhD8joXrZQQGZpPRTjVt2/H2voePmDuAGZ/RItSSoaJo
	 vcMEuZb3X/3KNFD4Uzcaq7zlVRrUp72Sa5p/7vz9jwgHUU3Fm/HZbV9Jl5SS7oS/LFBKO
	 DWoOdW7xrU/ZzH9Kf70odRPlgtvLalBFuwXSIfHzyCh/lJTI+E1o+dXQl4gIE/xW4Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTHP7ijR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C493C606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTHP7ijR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB0F1F000D9;
	Sun, 20 Dec 2026 11:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764608;
	bh=BONO1gX/q0f7JDP1wwJ2rbqEnyuWsxrCMheoCC3mz+M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DTHP7ijRDdOE0Dut9pS/dUES7il8tytfMA8IZ8N1fzok4pCHZPk358RBdrjjWRY0A
	 u7Iv77lFCH+fkuouCBjvYvBvs3OJuoBnGmSNey9vs7j3t9WOuEMZCeJxMh+EBayFVI
	 kyLS6F4dKWSOV+Ni/hG4RyNrupqSY/I3fz0808bF2HCgV2Yskom9kGPc9lkdr6CcdX
	 HTedRyyytvkwh4TcsGbHkTriQBgtkqi/QWxHR/WxBRTgk26+foGMtTuXMMlMXq4FJD
	 8gghZPmdxTulmHK7IUpAIk/AeT+Ec/wGWLzhjY3X3ePKEfJBUx/mfBd/e1XkOQGDyZ
	 YPYE3U23euxbA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Sun, 20 Dec 2026 12:02:08 +0100
Subject: [PATCH mptcp-net mptcp-next v5 1/7] mptcp: pm: kernel: no endp
 used before fully estab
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
Message-Id: <20261220-mptcp-reset-mpj-early-v5-1-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1902; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Dg3cVVigp2EOo/b0kC6mrpvWA01TNXtYx9b1r1WVjUE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVt/7c0+6wM9/P4MgF3VWTPs/T+B6x9lcHe6rYI3u2u
 nOsGRxTOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACaSbszwh1s5qlrFvNok133h
 3PaXJT85/yY5zZeKW7Y0VdzVgqOijeGv7J9N6j9ntK9Nvy/0cUHnDR6DnPhHS1g9xX7+cI+bGni
 JFwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

An ADD_ADDR can be received out of order before the connection is fully
established, e.g. when the previous data packet from the peer has been
lost. In this case, the in-kernel PM cannot create new subflows, but it
was still marking some endpoints as used before trying: the 'subflow'
ones in the C-flag case, or when they are also 'laminar'. They were then
no longer used as expected for this connection, e.g. when receiving
another ADD_ADDR in the C-flag case.

Only send the ADD_ADDR echo in this case: nothing else can be done.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch skipping the connections not fully established when
removing endpoints. It has been reproduced with Packetdrill in the
C-flag case: no MP_JOIN was sent after receiving another ADD_ADDR.

Note for the backports: in v6.12 and older, there is a conflict, because
mptcp_mpc_endpoint_setup() is not called here, and the ACK is sent with
mptcp_pm_nl_addr_send_ack(). The new check can simply be added right
after this call, in pm_netlink.c in v6.6 and older.

Fixes: 4b1ff850e0c1 ("mptcp: pm: in-kernel: usable client side with C-flag")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -net.
---
 net/mptcp/pm_kernel.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 47c6ccb0a29e..95810e835b6f 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -675,6 +675,11 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
 	remote = msk->pm.remote;
 	mptcp_pm_announce_addr(msk, &remote, true);
 	mptcp_pm_addr_send_ack(msk);
+
+	/* No subflows can be created yet: don't mark endpoints as used */
+	if (!READ_ONCE(msk->fully_established))
+		return;
+
 	mptcp_mpc_endpoint_setup(msk);
 
 	if (has_subflow_daddr(msk, &remote))

-- 
2.55.0

