Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247119;
	b=shE8FT+qv/2DWQDD/4GGOvhOL7HDrX2bu9xEK00KrqrFlyrCOcz4OFofK/RJkQFvpdpO
	 j/kNohYv3+C9e3u1wiTNUudXaCf4/G9sYsWT0m5hjMZK2V+dVRYmo+U9f41qpMH1aTa4C
	 N86xTR+kwiGiRQPXZH27LapGr83ZwLr5dnghlIaWsjtxj+YUnkK06d14E5XUL+5x1IjYP
	 YGJOFajyaWZOJImXJXGJg1xIizH2efxXmQCy/lx0LpuCvxrKPMkMrZroYtNKV6763T6NK
	 xHlKyA3GOv/ZtcmcpMgW6V8qZTh0fS7L75nBL+XYaCa2/DzKF31aksKmyyTDKtUTHHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247119;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IEjJKECN2/7VeWdgOV91/jwibzYFS9CqhpDOpHSZyCQ=;
	b=FsUhPv4UsJG81Fw0oLs0mRh40YduOeUcslg/dZ9zCcoQPKmfRO2/eEPy+UKG0plp+L3p
	 C+sfV4f/oYKwp1MsKnDB5Le0U3WdIidCkA9UbK+jd/13zaF1t9JioXY4oFOeWe5MBEDFq
	 MSl0csLN110CGORu+LVHFC/Zy7Rs3LOWtZyzgtIX02MhP/njJ6Q6inZXXLbJo5gFWpTNc
	 JTk7bqOjH2bB+yleaScsoGCjYC/bHqYVet6kY8GGMGka/eiG6xFF6+F+bRtQjh8wnzTra
	 wQ5REFdoQjDubR7FXh5h/9sTaCvW7Jy88psEYz6vVQuv16x6HiUpoYyjBNmor08gawg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T56j4FjI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC37B606A322;
	Wed,  2 Dec 2026 21:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T56j4FjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9BD1F00919;
	Wed,  2 Dec 2026 21:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247119;
	bh=IEjJKECN2/7VeWdgOV91/jwibzYFS9CqhpDOpHSZyCQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=T56j4FjI/PZavSfcZCLTYWta7HbpE7Ryzlw6ldC7yBk5Oo2WUGW5hJsj4ouJ12F9M
	 V1/MsoXHdBDK2cPv8M1SEKqq8e4j6lrbXsFKMJeQd/bzdSQqwEPZ9725Chr7BNZI7t
	 TpHFoJWpIwI7NvsgbBV2HNQRkjZnKQsBvEciAZEMK5f7OqmYtJ08T3MsGW0/9lUqaJ
	 rRbC6R6zfoWqa8TbxfXbyX6AE/m9kovjZC0hSOdm16sd+S1A+FpAyfJ2zS233Fby+X
	 uPIpQ+osoLKflgDesIU/iv1tzcPbjb9T1d2cRu/hCh0Bu2hDKqoyU+gqujXKvhdpXo
	 CVcKP1Siw9qYw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 02 Dec 2026 22:29:33 +0100
Subject: [PATCH net 3/9] mptcp: limit an orphan probing a zero window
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
Message-Id: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-3-9f03efcb1a17@kernel.org>
References: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
In-Reply-To: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3182; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ZyvWg8y4eva3hDTqr9Z7YtHolbpGvpy2Vy90OQqPCjQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF+uwO9XY3XPe/dutbRb0IQyCzycd5ddfX1n102FXiN
 vu9T1xbRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwER6RRkZevXn1QR7PDvKuM1n
 jbxp8y3/f2Xud85PVY9d1/54jV1sKCPDLp3tzgVJl/TdGbTeLfq4SNxMyy6+J+qgjtGBWv2mo10
 sAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Since the previous commit, an orphan with data to send is kept while
the peer acks something, at least the window probes: a peer keeping its
window closed, e.g. not reading, could then keep the orphan forever.

TCP limits this for its orphans: tcp_probe_timer() aborts them instead
of probing again after the max interval. The subflows of an MPTCP orphan
are not orphaned: they probe again then, and back off once more, up to
tcp_retries2. So check if TCP would have aborted them, when the close
timeout expires. Same with data in flight, when the peer has shrunk its
window to zero: tcp_retransmit_timer() only aborts orphans then.

Two corner cases needing non-default settings are not covered, which is
fine: an idle subflow refreshed by keepalives still keeps the orphan
when the stale detection is disabled, and tcp_orphan_retries is ignored.

This was found by an AI code review agent, while reviewing the previous
commit. With its reproducer and a long pause, the orphan was kept until
the end of the pause. It is now reset as TCP does, respecting
tcp_retries2.

Note for the backports: this patch is needed with the previous one, and
before v6.15, tcp_rto_max() can be replaced by TCP_RTO_MAX.

Fixes: e16163b6e2b7 ("mptcp: refactor shutdown and close")
Cc: stable@vger.kernel.org
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 82a0cbe38192..96b3baef341f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2814,6 +2814,32 @@ static bool mptcp_close_tout_expired(const struct sock *sk)
 		  inet_csk(sk)->icsk_mtup.probe_timestamp + mptcp_close_timeout(sk));
 }
 
+/* Would TCP abort this subflow if it were an orphan probing a zero window? */
+static bool mptcp_subflow_probe_timed_out(struct sock *ssk)
+{
+	u8 retries2 = READ_ONCE(sock_net(ssk)->ipv4.sysctl_tcp_retries2);
+	struct inet_connection_sock *icsk = inet_csk(ssk);
+	const struct tcp_sock *tp = tcp_sk(ssk);
+	unsigned long limit;
+	bool slow, ret;
+	u64 when;
+
+	slow = lock_sock_fast_nested(ssk);
+	limit = tcp_rto_max(ssk);
+	if (tp->packets_out) {
+		ret = !tp->snd_wnd && icsk->icsk_rto >= limit;
+	} else {
+		if (icsk->icsk_backoff < retries2)
+			limit *= 2;
+		/* a shift of 32 already exceeds the limit */
+		when = (u64)icsk->icsk_rto << min_t(u8, icsk->icsk_backoff, 32);
+		ret = tcp_send_head(ssk) && when >= limit;
+	}
+	unlock_sock_fast(ssk, slow);
+
+	return ret;
+}
+
 /* Before its DATA_FIN, keep an orphan while a subflow can send its data */
 static bool mptcp_orphan_keep(struct sock *sk)
 {
@@ -2829,7 +2855,8 @@ static bool mptcp_orphan_keep(struct sock *sk)
 		/* a live peer acks at least the probes, every TCP_RTO_MAX */
 		if (__mptcp_subflow_active(subflow) &&
 		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
-		    2 * TCP_RTO_MAX)
+		    2 * TCP_RTO_MAX &&
+		    !mptcp_subflow_probe_timed_out(ssk))
 			return true;
 	}
 

-- 
2.55.0

