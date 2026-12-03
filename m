Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308346;
	b=kr95AoMMNSbu4ON+lXNC5HnyFfskK2cseHZMIcAOccBxVt/effMmk6D+DoD3j/owPyJ/
	 X+DwCej/la9l2dKTe2NZvXhjSkEMSSvAT0lutWzjDLKRov6EtC+GHiaql2YYC94c9hQt3
	 Wl66tJ/Fk09pKjCqJUul8j91nxys7g7zSqQPIL9yLJMBOyqil6VIyGSy6pLplHmAKfyYh
	 3cH/NKfjOj9JlUeLjrTvqoOKEmxrLpLiGV7qfIh1A+s/L3P8LY0AJ1rYxMuEaPC9srtS2
	 tRgECjJ8TfX+Uhr/zwgdJlKEoOgWu7nXax7ysLqtFz7uW7TBgEeU3xTYijwmZPJO3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308346;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z516uHvTdOD7AYd8KkWgLp+tz2YpqcelHJr9hcfS2C4=;
	b=h9O8U/7R4DJu7U3qRMel9JCKecA06k0dBNMCGb3uU7PzyksxS9U7Ciwl3Dx88fAm8Q8m
	 ZxgHmX2+ChB6w+o32mjxhBGOBJcmyZH+eVeqjx5OuvFfPHcnqdqsNg9i2q5RWOQrpoWu1
	 NALG8e4CEdFH27h1KLJJhQGtwEqgvux11mG5kQ+kq1I6nUoWXvZXP0TNbVj0bU71TEZZg
	 FOb6H2HZHxZhZ7Dumei5lHdjljVITRA4DAqHKPrgW391ClTwC3NCF4ZL6YcJ0H+Y3MIrg
	 O/2jgCW4FgdC+3+3I/FdpvEctIxA6rFugoYmoPfomCMAj8X3zGq5fX7m539JAWwLHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKCI6lhj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AF7606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKCI6lhj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C21EB1F000C1
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308345;
	bh=Z516uHvTdOD7AYd8KkWgLp+tz2YpqcelHJr9hcfS2C4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=CKCI6lhjYMI7Rn/7bwwVqIF7jlU0S5+9Ut5X/jxX1IvltVKWZtiDGnhNbRaV8OBvn
	 LL6Tp0eB47qtYrhlLxSMlkuC/lPW1T5m67xSO6YS8aIIy2Gsh0GOaRNVVmft1bvYU7
	 TCfBl2k9OyPT79W2WEB6VBGnrAO/1coXkiI5ywxWPPwbaa7ewzBiW9PQwdK6Tz7zAY
	 3YB5d1effVGkZxzbL5gCTWzLfMduUT0Hk9dkD4DOvDGNaHVVlFjusIMr0YwPJc0F8Y
	 uhX76HHjjf030YzBeMIC6OXRyzjkOZhxQ4+KNH6V6Qd0l8STiBRHjAZRvVCDLTq9TX
	 4dxXUqBeJqoWQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v11 4/4] mptcp: update mptcp_check_readable
Date: Thu,  3 Dec 2026 22:32:14 +0800
Message-ID: <807f089a13de89bde374dada6cca518c093225bc.1796308130.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796308130.git.geliang@kernel.org>
References: <cover.1796308130.git.geliang@kernel.org>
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

From: Gang Yan <yangang@kylinos.cn>

This patch makes mptcp_check_readable() aligned with TCP, and renames it to
mptcp_stream_is_readable(). It will be used in the case of KTLS, because
'prot' will be modified, tls_sw_sock_is_readable() is expected to be called
from prot->sock_is_readable().

Co-developed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Gang Yan <yangang@kylinos.cn>
---
 net/mptcp/protocol.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index c75a1158f33e..eeb89b229346 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3741,9 +3741,11 @@ void __mptcp_unaccepted_force_close(struct sock *sk)
 	__mptcp_destroy_sock(sk);
 }
 
-static __poll_t mptcp_check_readable(struct sock *sk)
+static bool mptcp_stream_is_readable(struct sock *sk)
 {
-	return mptcp_epollin_ready(sk) ? EPOLLIN | EPOLLRDNORM : 0;
+	if (mptcp_epollin_ready(sk))
+		return true;
+	return sk_is_readable(sk);
 }
 
 static void mptcp_check_listen_stop(struct sock *sk)
@@ -4871,7 +4873,8 @@ static __poll_t mptcp_poll(struct file *file, struct socket *sock,
 		mask |= EPOLLIN | EPOLLRDNORM | EPOLLRDHUP;
 
 	if (state != TCP_SYN_SENT && state != TCP_SYN_RECV) {
-		mask |= mptcp_check_readable(sk);
+		if (mptcp_stream_is_readable(sk))
+			mask |= EPOLLIN | EPOLLRDNORM;
 		if (shutdown & SEND_SHUTDOWN)
 			mask |= EPOLLOUT | EPOLLWRNORM;
 		else
-- 
2.55.0

