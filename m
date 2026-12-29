Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546444;
	b=v2rCJyAqEJOc1sy0QG681LVWNS5UP+utQhIkGatugj7TDDbgUHV9gqBx0bIT+YKZ/hk2
	 iJ/kmAkNxamQDm8XNH1/3cKWVclb2zO32p+FNheNmntiL9uk3RU5TaWmulh8pZEp5dhSD
	 X4DRXk5PZlzg8reDiPciLTR4704fBdx32BEulb3VXsXncc9vpPavbVm/qIlq+dVMuWCNV
	 5F3uTSBp/gEoZuy9j7AKbnhRxpOHIqBjuKZrDcM1O8iPZKqLbyYBwYjkkbrJRsCZ/FJbc
	 7AwL+WDoqgP26zi8w7CV0heZp7GFR6MGzudeh20l2w9qSoCR8J+NSwkdMtQ9G5eWDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546444;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0fg2a6K/PRsU4CS4z0BYo3h/hUTTAK0QMOQpc1GuvxQ=;
	b=aZbwjkPwj9l7CbtRQdrrxfL0BO5T+QWQ60ftW72LaUCSaawHHEzg1u7SxtLW6kZy9PjN
	 IVSfxEQXDmrX1nUslddK9eiHKC5c/m8ZfHs+hGwP4JCUti1QufDQwGbQBlbqlKyFUzGwM
	 4wWDeAyVANhABI4NcgBxBrEOossZaISyrP7bAxw4wbhOXsRHW6UBUHkTg2IuFTkMcS+uU
	 KoD2B2hk4jdT5rubIN5YMZA0NBJRo5ofSdC7Hilhc9WmmdyQNwosfac+owUq/GqFXvE5K
	 ZiVTAO3x3z3ctOvdNQhliE2Da1iSquv2Ng68FFoVP+2dckPueZxsm18mEarj408rzSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fs9PdaKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218E2606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fs9PdaKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4185B1F000D9;
	Tue, 29 Dec 2026 12:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546444;
	bh=0fg2a6K/PRsU4CS4z0BYo3h/hUTTAK0QMOQpc1GuvxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Fs9PdaKshmqzKSS7IaghnnKHc9aGsNxbC77i6zwikcYE39P7y2zUzhBGFSHzqRY9k
	 AHUFNtuxgtjSvCU31VCS8IoalVgMDwO8xkFbf7/tfSWi5lTjHaOv5PySH6J0Hp2OYQ
	 1VJiH/qEemLUyECWIk9W+sQXJdMyKfQii2VXLXgQlVBUjiiB0CGovvtWB162EktXBh
	 axC82Pl7ZpALMRSKZTTJQqlfjZd+Z7HVX6A4juIW5NwIe4gnBBx8dxmmj0lTp7VCV2
	 YuFjORhkA9bW8gCdh54T1veeQ7iMbL36dUsRa/0RgHEgES5b//rIL1jXC76negSXAG
	 lyc927re6qnDQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:12:21 +0100
Subject: [PATCH mptcp-net mptcp-next v8 1/9] mptcp: pm: kernel: no endp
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
Message-Id: <20261229-mptcp-reset-mpj-early-v8-1-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2984; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=7lf1+HQzqoUNT3ZIOSIkQ/7fgbaht39tEET02s7ZSl4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNlzC6fJfQl9ONc3NvmVa7rb6ypM5aWn6Xst7Rjjfhq
 gzXn9h0lLIwiHExyIopski3RebPfF7FW+LlZwEzh5UJZAgDF6cATGSzHiPD78rl+XIHD6RZdV//
 Lef2yL6vfPKKyXnLrr0R+5f5w0trFcMfbvbz3prm87/rWEpWfVhu32W6unXDnpcKWil3mn49D9j
 JDgA=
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
this point. The endpoints are looked at later, once the connection is
fully established, or when receiving another ADD_ADDR for the 'subflow'
ones in the C-flag case. The same goes for half-closed connections,
where marking the endpoints as used was only visible in
mptcpi_local_addr_used, except that the endpoint linked to the initial
subflow is still looked at: an MP_PRIO might have to be sent.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch skipping the connections not fully established when
removing endpoints. It has been reproduced with Packetdrill in the
C-flag case: no MP_JOIN was sent after receiving another ADD_ADDR, and
'local_addr_used:1' was reported by ss on a half-closed connection.

Note for the backports: in v6.12 and older, there is a conflict, because
mptcp_mpc_endpoint_setup() is not called here, and the ACK is sent with
mptcp_pm_nl_addr_send_ack(). Only the second check is then needed: it
can simply be added right after this call, in pm_netlink.c in v6.6 and
older.

Fixes: 4b1ff850e0c1 ("mptcp: pm: in-kernel: usable client side with C-flag")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -net.

v8: more accurate comment, and commit message for the C-flag case.
    (Clashiko)
v7:
 - Still look at the endpoint linked to the initial subflow, e.g. to
   send an MP_PRIO: later if not fully established yet, or directly if
   half-closed. (Clashiko)
v6:
 - Also skip half-closed connections. (Clashiko)
 - Comment: drop "yet": now also used after a fallback. (Clashiko)
---
 net/mptcp/pm_kernel.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 5aa085009ecd..28513491dc91 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -695,8 +695,19 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
 	remote = msk->pm.remote;
 	mptcp_pm_announce_addr(msk, &remote, true);
 	mptcp_pm_addr_send_ack(msk);
+
+	/* Too early to create subflows: only echo this ADD_ADDR */
+	if (!READ_ONCE(msk->fully_established)) {
+		WRITE_ONCE(msk->pm.work_pending, true);
+		return;
+	}
+
 	mptcp_mpc_endpoint_setup(msk);
 
+	/* No subflows can be created: don't mark endpoints as used */
+	if (!mptcp_is_fully_established(sk))
+		return;
+
 	if (has_subflow_daddr(msk, &remote))
 		return;
 

-- 
2.55.0

