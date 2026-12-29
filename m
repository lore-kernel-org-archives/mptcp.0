Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586926;
	b=jx0X2dUhtZBysLZ5yowjsmefTv7Anvi5oN+yVD/ncqzhH+r/gGwQP6IlaUfqZ2azng+i
	 ZD4QHmpNOv7quTfafn8VskvLp/EaDj8uLeD3AEP8eyE8czo91iuissIfketMrSfI3RqS8
	 NXvDh+9TVFBPMg3vpQMNYc4bchtXbR1mJkbQ9b/sGy0FznhD07mKdhH1lCxb/gbH0DyJJ
	 tiN1JHOkAnKJ5uckaak4I+sSgh2aZPRKWRsKGm+KTgKNJg2ZqHh8HvboZOufAqHiMzvK/
	 rQ9JdEFA1eKPIpDpooEsKaoCH1V0+9tl4J8zPDgpzSfNuZZzdDk8ONfPQolQnkEZB5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586926;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ex/zDBfC8lF1b6I8G0Z+LYB0A1yKG//LfzJ9hNoY9uY=;
	b=w4lfDsxs6U3l1yC8VQhqyR/EYDjUFYxAxwUbT/goGIgpJEAiGFmO9m3NhLRLdtbS+Uyf
	 XZSJnXuFiwmdSMHXItLinxg6BuUhHD2fEjkEHoVtQme4IjEGcg1kAaCDDCAHEZp8jeZDG
	 SVuKJBqmcReMl0y+M6yxImw4qNHZz4LCvnZHnvBzJCH03QZrYhOOzhaz3THSOGqoHgycn
	 dK1fZW/C6zZ8EXwdWg+Hw1H6VqgcCnQx47SPGHOHmv9tWZ2WTFkmRSRUpNDTLcCp/xTVa
	 uSzWTntpZ3+jjVlrKkfH7rrFi10hEHKRW8l4FCnNfKtRNTz6rIua1cnNSQq7zIlzdHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqGBH36s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B93606A335;
	Tue, 29 Dec 2026 23:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqGBH36s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711E81F000DB;
	Tue, 29 Dec 2026 23:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586926;
	bh=ex/zDBfC8lF1b6I8G0Z+LYB0A1yKG//LfzJ9hNoY9uY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XqGBH36si/FmpEOweVadI6+9KnvOkxbudji3Qf0EeFCVdwTDYYmRFFvqd/gn9+V4w
	 tYyDpOY/RVG2sVm22OQnCNjTKpKC+fXbYzv9UwuUjJrfPTemBt/3gNcF7eE/9avvNQ
	 ZqcL3oU5SawXGG89Z3MJD3Blm9K/qeM7NMc4YTTJyw8zzGt9Y/3xUjzEPSZW6togU1
	 nVGf4jGy+/zhy4T86XkChZGKyzWru+teqkUbUqgDOPlMCVAX05ItnouD5bElkJsOti
	 ZY7jKYi1xBmP7KyLec4u6I9BK6MhtpdcXn8JqUnrUt7c2wgQpOeeuRnYMyM69nvCd+
	 YudzjjQfrDKig==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:13 +0100
Subject: [PATCH net 05/11] mptcp: close the subflows from the join list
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-5-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3221; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=iBXvvLeMi3aCDBt7JncaDfbkIev6SVwiSMS0gzxIGgM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnMQ1F+bfUWd+2jWvccM5qeIp/my8E1R27LQy+L9oe
 eg6idcGHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABN53sfI8PLnzbmia2durRFg
 2qiuoiwuGKq/jOHYwrtuf82dNWdnL2D4H1Gd8zTxQHx2l0meiEg2z8nVTzi2eO1LdNsiY3vy8Es
 PLgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Tao Cui <cuitao@kylinos.cn>

If a passive MP_JOIN subflow gets established while the MPTCP socket is
owned by the user, it is added to a list, flushed when the socket is
released. In case of disconnect, this flush is skipped: the subflow
stays established, and it is leaked with the MPTCP socket.

Similarly, if this socket is closed at that time, e.g. by close() with
unread data, this subflow is only reset by this flush, after the other
subflows have been closed: it is never closed, and leaked too. A peer
can then try to trigger this on purpose.

To fix this, flush this list before closing all the subflows. Nothing
more can be added to it then: since "mptcp: forbid fallback when queuing
an MP_JOIN", the state is checked under the lock protecting this list.
On kernels without this other fix, e.g. v5.15, this check is needed too.

The disconnect case has been reported by Sashiko, and the close() case
found by an AI code review agent, both while reviewing other patches.
Both cases have been confirmed with a debug patch keeping the MPTCP
socket locked in close() and disconnect(), and Packetdrill scripts: in
the meantime, an MP_JOIN subflow is established. Without this patch, the
number of allocated sockets was increasing with each close(), and the
subflow was still established after the disconnect:

  mpj_join_list_disconnect.pkt:29: error executing `test $(ss -Htan state established | wc -l) -eq 0` command: non-zero status 1

Note for the backports: before commit 9d8295960300 ("mptcp: make
mptcp_destroy_common() static"), in v6.19, this function was lower in
the file: the same lines have to be added there.

Fixes: 3e5014909b56 ("mptcp: cleanup MPJ subflow list handling")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: if an MP_JOIN is refused while a disconnect resets the PM
counters, a warning can still be triggered when decrementing
extra_subflows. This is fixed by "mptcp: pm: tolerate extra_subflows
reset on disconnect", later in this series.

Note: the comment in mptcp_finish_join() is updated by "mptcp: detach
refused MP_JOIN subflows from the socket", next patches.
---
 net/mptcp/protocol.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index dad2e02978cd..4e6cb43b234b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3793,11 +3793,17 @@ static void mptcp_destroy_common(struct mptcp_sock *msk)
 {
 	struct mptcp_subflow_context *subflow, *tmp;
 	struct sock *sk = (struct sock *)msk;
+	LIST_HEAD(join_list);
 
 	__mptcp_clear_xmit(sk);
 	mptcp_backlog_purge(sk);
 
-	/* join list will be eventually flushed (with rst) at sock lock release time */
+	/* in TCP_CLOSE, nothing more is queued: flush (with rst) and close */
+	mptcp_data_lock(sk);
+	list_splice_init(&msk->join_list, &join_list);
+	mptcp_data_unlock(sk);
+	__mptcp_flush_join_list(sk, &join_list);
+
 	mptcp_for_each_subflow_safe(msk, subflow, tmp)
 		__mptcp_close_ssk(sk, mptcp_subflow_tcp_sock(subflow), subflow, 0);
 

-- 
2.55.0

