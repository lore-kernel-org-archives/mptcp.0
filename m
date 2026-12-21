Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877426;
	b=AsGOqr0bK54oBJHtBP8BbrH/4eESZyhrkMm3YLXq7uSNEsVu7A9x104+Ifk6pNjUDL3R
	 ZeSYBtyKNgtrN5nZSAKisBEqRfcIr6xvGM0eoMAQp1Lzhi+mW1++Ciw8AKVPdDI05vtyZ
	 scjqfgQ2ugaxVkpqo+jEJEWhPVbq78DGP6nPBZAOrBEjRkK6ro06bKsJDY8w3jyFfLQtb
	 buhIZLMp2815WaUnUJXzU2QYDhfZnIzRr+VNfLdhHAcznlzmeFEu/khq5f1uhmXnvkPFM
	 jTBsVDdNEPcCDiBco7HIuVbLqBLgXsgdVOX1/Mz/yuRNZd2rKkO0wBOixigPFhzvSjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877426;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M9YU/Nv5vV/jmVpgHmSAEhWHLe5palKlmSiFNp60V3k=;
	b=MqN5LKV0Z6u3gzfvKd9v3P3kXEVxd+Q6cYokonxbTK4DW1ltd60g/1oiSwiPHpBatTjH
	 KmNwxLvax1BrJ5WBsmhVKjmfjiw7dvXrxj99g9+ashiV1lZBMEhsqtPxy4x82j1MHtTXu
	 nO/6DK0r6G9IUG3RsXDltCs7yUjnMz0rfLoT0vbLJQJ+7XA28/FsFLBD1VK/Dbc0EabQW
	 7WxcRGt6NFZ9TREpkfDeo0+f3nYvn1qzGBheS2YPxZ0NIxZs03+ObH7Gixb2x8aVGIpJm
	 Dy+/nVxKHC+EiTS39PeozCxz58qc+vm3KDQqLvp7eB/O+BRqFJaNGnTF9p7Fgt+4Ujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKKzvDtu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931D46071447
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 18:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKKzvDtu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 916081F000DA;
	Mon, 21 Dec 2026 18:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877426;
	bh=M9YU/Nv5vV/jmVpgHmSAEhWHLe5palKlmSiFNp60V3k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HKKzvDtuPYNh1jZaY4btW+QrXXgCCx7Qd/qv6YQXarIoD1IFkGzX8autkKU6dxTuK
	 tSYPuZqOQg9cGezBgdEKCw49GsbOD+pD09PhEyfTJO+/5AWYqeNSPhaUiV5+yj8WHX
	 +6v4NWiFFLfPEBB2PLPNDRy2Z/yZRYwEC2iNt7xs7wTpQhXhMm6+ycNdF+Fux3W4DL
	 QxUQiBqMy7fTzN3t4FM4S8ZQIPTxwAlOGN6uzHP4bLy/0FPP1uJDz9BzqbJx/0lrxw
	 IHui+XANdIKlMgq9e2kYkD1oDaGEZYse3lkY50SjGjtE3qXtyInY/e2mWP6aE+e/+5
	 xNctOnlWitFbw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 19:23:29 +0100
Subject: [PATCH mptcp-net mptcp-next v6 1/8] mptcp: pm: kernel: no endp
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
Message-Id: <20261221-mptcp-reset-mpj-early-v6-1-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2234; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2BVEBqYEkkSt7Qz8ABvxM2bvNaXSACXHo6q18HOOf2A=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI181Y/tD58d43Ck/z55nf5C6r2971hvvQzke/hJP7/3
 BUz3u6e3lHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjARqf2MDP8Wc2S+mVXPtiud
 hWXC/61M2X3FShL1C9ZzrV054/rprCxGhvWThU9rz77Umu4h2Kf6+/5y94l7sht35n7fFPbs3Km
 ZYewA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

An ADD_ADDR can be received out of order before the connection is fully
established, e.g. when the previous data packet from the peer has been
lost. In this case, the in-kernel PM cannot create new subflows, but it
was still marking some endpoints as used before trying: the 'subflow'
ones in the C-flag case, or when they are also 'laminar'. They were then
no longer used as expected for this connection, e.g. when receiving
another ADD_ADDR in the C-flag case.

Only send the ADD_ADDR echo in this case: no subflows can be created at
this point. The same goes for half-closed connections, where marking the
endpoints as used was only visible in mptcpi_local_addr_used.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch skipping the connections not fully established when
removing endpoints. It has been reproduced with Packetdrill in the
C-flag case: no MP_JOIN was sent after receiving another ADD_ADDR, and
'local_addr_used:1' was reported by ss on a half-closed connection.

Note for the backports: in v6.12 and older, there is a conflict, because
mptcp_mpc_endpoint_setup() is not called here, and the ACK is sent with
mptcp_pm_nl_addr_send_ack(). The new check can simply be added right
after this call, in pm_netlink.c in v6.6 and older.

Fixes: 4b1ff850e0c1 ("mptcp: pm: in-kernel: usable client side with C-flag")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -net.

v6:
 - Also skip half-closed connections. (Clashiko)
 - Comment: drop "yet": now also used after a fallback. (Clashiko)
---
 net/mptcp/pm_kernel.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 47c6ccb0a29e..1a323659bb8a 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -675,6 +675,11 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
 	remote = msk->pm.remote;
 	mptcp_pm_announce_addr(msk, &remote, true);
 	mptcp_pm_addr_send_ack(msk);
+
+	/* No subflows can be created: don't mark endpoints as used */
+	if (!mptcp_is_fully_established(sk))
+		return;
+
 	mptcp_mpc_endpoint_setup(msk);
 
 	if (has_subflow_daddr(msk, &remote))

-- 
2.55.0

