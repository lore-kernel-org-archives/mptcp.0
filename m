Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932340;
	b=bjzKfz7o2H3E0FE42F0TXEUuv6RCpUu64Mk8m1xOGhrAZukfOrpeTGb2Hnay0tb0/+6N
	 f9Hx8G82+iEGE523zpWz/TqoauhwjTk/LkzD9ECYu+50gG+NYwQ5+lTab4yI0sZCSwnVB
	 iaU6vNFxIPtl2KhPJ8DV0r/n6fLoOTFgN975qcI231mmh/0EdC0Rtse6ijR47YHXvfKK6
	 W1aNrS23m74AitPv03/c1JtqNtkeJ4i9wnQzJSPGmP/HSR+DyqSNDMktfrZUt29QCzWsi
	 RAxbgqIifZne6SAsERkwkKuNkuwRD8+gEZZfT9419osPcHZHeT9EcputZU5KT+ZZSAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932340;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YUwY0unPvqutVxegxtw09LYD8xE6WLxNHJAuUApfCYw=;
	b=afuG9lTBWi4mhRcRFdnUMlakPVZgegpWLHAfcA0qS3DcYwu0HQfI75AmFVgOKIfSr98B
	 0lWiyIBwA5/LLlHFiQEUonBFgqvYKx6uOa1BqG0fNZljzL/bIMO2JqR9WAqtzshPd3q75
	 uc1Iba9dZURDykUg3yo3eCHckQ2ptdA5NX3n1QLCQJmskoTIyTaMGftFP+prIEgWemO3H
	 6wiiwJDQ+Utt0KXMFkuXuE1o7IqSQNBWVuyMB/K10tQZiDe1zfEzOPLJv7mWrahhWwOrj
	 R2zTiaIBQTRQRfyEs6A7kQnFt/7yGtYw4WhrmyrOx9+d3ipHSxryA7/goRPnNJUCVXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/ZtOOXQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201E1606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/ZtOOXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6BC1F008B3
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932339;
	bh=YUwY0unPvqutVxegxtw09LYD8xE6WLxNHJAuUApfCYw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=M/ZtOOXQOeP1nttDEqWx5ioIuJW9P3moZuZpQALhqCxt0pxyasB3QcoTGLgwrStPm
	 K7oTnnKhDqq8RMbSgOZMWC7mOzYi+ORPR/f/cpu5piMkBTeIE0vzNBbmlF1K7VhEli
	 SCds8Qlm6lAAMLZtpLds6lAe8AKq4EWdMKGVbMciFXGKhP9AUB7kK3kwkTT5JkYhI+
	 a573rCJarr2og3gf+5qx1vMeGT52A1HNhpEX2ozkk8hjQ+ZcT8SSadUKiuBim5lLoj
	 uGGQamov25bOeDDGnI1Iap1qMyoSDZxv0iDJOgzF1f+y9UDWf7SLyP6qQwjtn03DU8
	 nG4acRzt+77VA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v19 5/7] mptcp: handle so_zerocopy in setsockopt
Date: Tue, 22 Dec 2026 17:38:48 +0800
Message-ID: <47c866f4cee0f9a11d2a5e031c69bac994258a6a.1797932095.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797932095.git.geliang@kernel.org>
References: <cover.1797932095.git.geliang@kernel.org>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geliang Tang <tanggeliang@kylinos.cn>

SO_ZEROCOPY is rejected by MPTCP setsockopt with -EOPNOTSUPP, even though
mptcp_sendmsg() already supports MSG_ZEROCOPY. The flag is never set, so
MSG_ZEROCOPY always falls back to a copy.

Add mptcp_setsockopt_sol_socket_zerocopy(). It checks that val is 0 or 1,
sets SOCK_ZEROCOPY on the msk, bumps setsockopt_seq and propagates the
flag and the new seq to all subflows. Wire SO_ZEROCOPY into the SOL_SOCKET
dispatcher and drop the unsupported comment.

sync_socket_options() also copies SOCK_ZEROCOPY to new subflows. Propagate
SOCK_ZEROCOPY to the subflows so that TCP children accepted by an MPTCP
listener inherit the option when the peer does not negotiate MPTCP. Such
children are handed over to TCP and use tcp_sendmsg_locked() directly.

Update the MSG_ZEROCOPY documentation.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 Documentation/networking/msg_zerocopy.rst |  8 +++---
 net/mptcp/sockopt.c                       | 30 ++++++++++++++++++++++-
 2 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/Documentation/networking/msg_zerocopy.rst b/Documentation/networking/msg_zerocopy.rst
index 78fb70e748b7..a06055f1243a 100644
--- a/Documentation/networking/msg_zerocopy.rst
+++ b/Documentation/networking/msg_zerocopy.rst
@@ -7,8 +7,8 @@ Intro
 =====
 
 The MSG_ZEROCOPY flag enables copy avoidance for socket send calls.
-The feature is currently implemented for TCP, UDP and VSOCK (with
-virtio transport) sockets.
+The feature is currently implemented for TCP, MPTCP, UDP and VSOCK
+(with virtio transport) sockets.
 
 
 Opportunity and Caveats
@@ -175,7 +175,7 @@ read_notification() call in the previous snippet. A notification
 is encoded in the standard error format, sock_extended_err.
 
 The level and type fields in the control data are protocol family
-specific, IP_RECVERR or IPV6_RECVERR (for TCP or UDP socket).
+specific, IP_RECVERR or IPV6_RECVERR (for TCP, MPTCP or UDP socket).
 For VSOCK socket, cmsg_level will be SOL_VSOCK and cmsg_type will be
 VSOCK_RECVERR.
 
@@ -238,7 +238,7 @@ Implementation
 Loopback
 --------
 
-For TCP and UDP:
+For TCP, MPTCP and UDP:
 Data sent to local sockets can be queued indefinitely if the receive
 process does not read its socket. Unbound notification latency is not
 acceptable. For this reason all packets generated with MSG_ZEROCOPY
diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index 76d87e5444a9..cb9cc54f6a52 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -185,6 +185,31 @@ static int mptcp_setsockopt_sol_socket_tstamp(struct mptcp_sock *msk, int optnam
 	return 0;
 }
 
+static int mptcp_setsockopt_sol_socket_zerocopy(struct mptcp_sock *msk, int val)
+{
+	struct mptcp_subflow_context *subflow;
+	struct sock *sk = (struct sock *)msk;
+
+	if (val != 0 && val != 1)
+		return -EINVAL;
+
+	lock_sock(sk);
+	sock_valbool_flag(sk, SOCK_ZEROCOPY, val);
+	sockopt_seq_inc(msk);
+
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+		bool slow = lock_sock_fast(ssk);
+
+		sock_valbool_flag(ssk, SOCK_ZEROCOPY, val);
+		WRITE_ONCE(subflow->setsockopt_seq, msk->setsockopt_seq);
+		unlock_sock_fast(ssk, slow);
+	}
+
+	release_sock(sk);
+	return 0;
+}
+
 static int mptcp_setsockopt_sol_socket_int(struct mptcp_sock *msk, int optname,
 					   sockptr_t optval,
 					   unsigned int optlen)
@@ -213,6 +238,8 @@ static int mptcp_setsockopt_sol_socket_int(struct mptcp_sock *msk, int optname,
 	case SO_TIMESTAMPNS_OLD:
 	case SO_TIMESTAMPNS_NEW:
 		return mptcp_setsockopt_sol_socket_tstamp(msk, optname, val);
+	case SO_ZEROCOPY:
+		return mptcp_setsockopt_sol_socket_zerocopy(msk, val);
 	}
 
 	return -ENOPROTOOPT;
@@ -352,6 +379,7 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	case SO_TIMESTAMP_NEW:
 	case SO_TIMESTAMPNS_OLD:
 	case SO_TIMESTAMPNS_NEW:
+	case SO_ZEROCOPY:
 		return mptcp_setsockopt_sol_socket_int(msk, optname, optval,
 						       optlen);
 	case SO_TIMESTAMPING_OLD:
@@ -397,7 +425,6 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	 * SO_CNX_ADVICE is currently unsupported, could possibly be relevant,
 	 * but likely needs careful design
 	 *
-	 * SO_ZEROCOPY is currently unsupported, TODO in sndmsg
 	 * SO_TXTIME is currently unsupported
 	 */
 
@@ -1683,6 +1710,7 @@ static void sync_socket_options(struct mptcp_sock *msk, struct sock *ssk)
 	}
 
 	sock_valbool_flag(ssk, SOCK_DBG, sock_flag(sk, SOCK_DBG));
+	sock_valbool_flag(ssk, SOCK_ZEROCOPY, sock_flag(sk, SOCK_ZEROCOPY));
 
 	if (inet_csk(sk)->icsk_ca_ops != inet_csk(ssk)->icsk_ca_ops)
 		tcp_set_congestion_control(ssk, msk->ca_name, false, true);
-- 
2.55.0

