Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247131;
	b=Ky81Y0riAjO8ZxoKEaofFpLUIGz9+n7jHH3PhiTPJKKh/Z5CXdJUg6ys0c58W6/cEU67
	 y4iOgHE5pyGfDXb644l/GOxATOf0ib6AbXpR5dHt8O2OkpDioFk+NzG4tFdtKMNQWQ7Po
	 j+OSKXMnkfbPI9Dp8hPPXdF+TVykq4kBrBuHElBCYksWhkAXHG6ixu7bnZAF+vujb7EC8
	 eDZKBKvuLZB89/wsWLWHWpBNpMRhzXEZ1inC9nuU/P6DRQ1j+Al7b3eCOvC6+fgyj0lph
	 B+sV5eogR4GJZiswA4cKj7jdLWyX1+VVELkgCzt2pjl0OoaLrz5n8A/AyItagCe8ZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247131;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=K9ZJlT59nwcTitgWC03Bt3N52Ps4nGsDxhxS8uif1Mc=;
	b=V3fu4ksZcMjkuRUpk+mXgIjo2Xl0Mm/MSNyhviw/CWJ0oM3MTKA68khJqMqKBHGNGjoP
	 R52tjir3yxUawjg2SUApBUyqEx57nD378ILcUSBuv6WQpq2nWeT1ZE4D5jTDy4Gp9aS9u
	 dMEC5WfLoOk5CAcQ9/ooOd2J7aIi2FzY9zJ5yRYN+lV+aUj/GlH1CJWguc98zakoBasZx
	 /vzZCi5SGgZVUINqfa70ZWfOpdODoNFgO42O7mwpivPeKFcLsm66rJ+Xg809AyGgwdYV8
	 lcjVYlJayEpayqR9f0CxDXKWCU/G+XGmXzBsmt102IDLvXBux40c9v6ilNEgsqDHaAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m7/b+mBN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004D6606A32F;
	Wed,  2 Dec 2026 21:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7/b+mBN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A4721F0089C;
	Wed,  2 Dec 2026 21:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247130;
	bh=K9ZJlT59nwcTitgWC03Bt3N52Ps4nGsDxhxS8uif1Mc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=m7/b+mBNASf5noltVgy7wKBnp4B8P6qWDOroxlL3eLmPIjI/cw9TuddOytNGlIbEi
	 nFGl6AWKJ8FGNMb59ZQrCV/ebB0DPELalWl54piZhCZRqmw+LPNGosc6+CwzomJbQK
	 GbQAL0CTBW3j3Pn1r7r5U7yx1DVnNFIyFTPPp7lYKFUy8H+vJRYbo2wm7mTPaxf5Vb
	 TIRYktvS/FKflfTDpfk3tZ4giuOMj7REb8IABTr58sBiqFO0Mu9N7ysgzgR9XM9/ws
	 wZZB7SZHHzCsn3VA50PQB4ngnBn3d0+e5BHk9BDM+aLDv5MtQkr+DpgWPzGp5g2Wis
	 9lJczJ84xhPtA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 02 Dec 2026 22:29:37 +0100
Subject: [PATCH net 7/9] mptcp: reclaim forward memory after coalescing
 skbs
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
Message-Id: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-7-9f03efcb1a17@kernel.org>
References: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
In-Reply-To: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2985; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=NQktYGrkhF9dobfoB4r3hpVbA0ZEFlP8gkq9gAoa5DQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF+hx3MFlflgyrWHhH1qz4xtLz/dzKN2alnjdPdAtdE
 RQwo6S5o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCJf1jEyvDf2vb7UruIW+3Fm
 tn+3Ztbz7wxnfD9xwq+W0xeec1/p9WH4nxoiJ570YIGmVba4oGdIY7dXy8yUxt3e6WofPSalBps
 xAQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Chris Mason <mason@kernel.org>

If MPTCP sockets receive many small segments whose data stays queued,
TCP can stall on the whole host, and an MPTCP server can be OOM killed
in its memory cgroup, although almost no memory is in use.

When the MPTCP socket (msk) takes over an skb from a subflow,
mptcp_borrow_fwdmem() adds skb->truesize to the sk_forward_alloc of the
msk, and the subflow reserves new memory for the next skb. Both
sk_forward_alloc and sk_rmem_alloc count against tcp_mem and the memory
cgroup, but only sk_rmem_alloc has a limit, sk_rcvbuf, so what queueing
the skb does not move to sk_rmem_alloc has to be released. But
mptcp_try_coalesce() moves only the increase in truesize of the skb that
receives the data, and skb_condense() in mptcp_data_queue_ofo() can
lower skb->truesize, so the rest piles up in sk_forward_alloc.

The fix used here is to return every whole page of sk_forward_alloc with
sk_mem_reclaim(), in mptcp_try_coalesce() once the merged skb is freed,
and in mptcp_data_queue_ofo() once the skb is queued.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
a remote peer sends 33000 segments of one byte after a hole in the data
sequence, which are merged in the out-of-order queue. Without this
patch, the memory forward-allocated by the MPTCP socket -- msk_f -- grew
with each merged segment, above 29 MB, versus 3200 bytes with it:

  SNAP label=stage1-1-connections tcp_mem_pages=7168 [...] msk_f=29445248 [...]
  [...] OFOQueue=33000 OFOMerge=32862 [...]

With more connections, the original version of this patch reported that
the TCP memory went above tcp_mem[2], stalling the other TCP
connections, or that the memory cgroup went above its limit.

Fixes: 9db5b3cec4ec ("mptcp: borrow forward memory from subflow")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: the rest of the borrowed amount has
  to be released + how the issue was found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index e89ed0b1e421..8649e739ae50 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -196,6 +196,9 @@ static bool mptcp_try_coalesce(struct sock *sk, struct sk_buff *to,
 	sk_mem_charge(sk, delta);
 	kfree_skb_partial(from, fragstolen);
 
+	/* release what is left of the borrowed 'from' truesize */
+	sk_mem_reclaim(sk);
+
 	return true;
 }
 
@@ -421,6 +424,9 @@ static void mptcp_data_queue_ofo(struct mptcp_sock *msk, struct sk_buff *skb)
 end:
 	skb_condense(skb);
 	skb_set_owner_r(skb, sk);
+
+	/* skb_condense() can shrink the truesize borrowed from the subflow */
+	sk_mem_reclaim(sk);
 }
 
 static void mptcp_init_skb(struct sock *ssk, struct sk_buff *skb, int offset,

-- 
2.55.0

