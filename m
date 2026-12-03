Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292859;
	b=nq62Dc9rDrvVfuAFeBMjYKdbqgcU7DQTZqxuYkofdU5y3DkoN3vwZi+fZnBhcI7yT5Mn
	 MBK50cmvo2iX/QYFtEq7biF6oyP//tqrIZVUSQY8ea+g1ruxU+SpuR26QqPw1tT2XZeDH
	 0ir8gNo+H9GvyKcJFOL7CWzlW4t55jjuDDAIeLoxNOZZe1UYm3QnkeI/7KBlIEUtKR3VV
	 LuTt5DWocuUFmRoV76a8vInZnmfrEttKxBR9BKEwvGXsfdmB90VT3SYReZFd14ovo6iAl
	 K7U2qrSh0p61+A5WXyW7XAFAGZ958M1E9q5Ji4BWDGttCyJ2vVGtSLqpHCLsXzqw8QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ctZnuX2+9ZhnrE1mYxcQyycfGLrDy8rvSm564bSO3u8=;
	b=wclEnRpaVhuDp9yfwXGlUBz0Bfhvy1TPFdna1kISgTOEfVlAC/B1d/9n64LpuZR/L26m
	 FS4ACTPxegW7g5Lz7RbY2vic1gsx2PRXX0xPxKx0LdR8thcTSV6eeNEe0jCe+fUlIx4DT
	 p8eLrI4g9EUBfvd9x7gnTHH6f5AHtsY5bEjqYRZPrrAYhu9eeBiJLIfvaRKt/BiJcucxv
	 C+rIOov8fIHWDSRk+yDaHqeRUKR983n8/xndRCUPzF06xVSnvb9iMNfZGsu9MCxNFBF44
	 rXgm6qW9qXlWOCVVwXf88M7yml8wiBIIZF/rdRiLwMK5BizKwPVPzKCYQzoxmnx9JCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XU/3tBim";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6340606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 10:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6340606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XU/3tBim
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdab938dc83so5599522a12.3
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 02:14:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796292858; cv=none;
        d=google.com; s=arc-20260327;
        b=UQ80yyvnku5cYJ2pNDrKW+BLi5zHR9QTygxaxgJdpK0MeRzAAib+7iPb7gZV96Hyq5
         qXlewIeYqZIRqANCfD4+Cq0lD1DMzBe23w24Mh2oUnvsqELrg9TI29YHExTN/RL4bySA
         M/SMUBRA4hK4gFAq4/mRl64/M6XP1QiJTBb7XfhgK6R0Nsjz6UCTlPzNUPW7VyNKCQfp
         1JBDzusBhdVyCKtFFYUhud4BVa2MbBtv1TwT3zMIZPiLWqtB1kqGJbryo9FW810lUv5b
         tBRW5+DLj56KSaR0KSj84bi1RW5HVSAKSXsc3bZl2sH0Kzjpbsg6kf1ejUVmAn+b24gs
         RMmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ctZnuX2+9ZhnrE1mYxcQyycfGLrDy8rvSm564bSO3u8=;
        fh=KoOOhf6J2pokZKo/B0+oz08+WVYAFzmgcZVfHglZF2o=;
        b=K6UuOvGreIAYPGaZM1zLRRRrJdiL8tqFrYg3zRKbanZyR7oTSuU27HgbOCIJWpYM7O
         IzbDXL4s3ahoyS6Ay0NGjnUyTUnYvLq8ID4HnZqvdr0lJxsqSr8PnigunoSL1oetpam6
         RkhyCVa611qloY7lB3Z/Reub8Bgxg2Z3tKBXBUpORQkuRaPY6KTnse0Tl+klyf5CMMO1
         uWTOvnwWBE2DwP4am8C+2Q3cO1/Z7WjvyA/HZiuFf071gWLtAg9EZuu6XCDx20yfLSAm
         VXHzKwKNY6FhzXxHr7DaysmgkfqRuw3cAY5gSrE2S0ZeKYRXGYEtj/Fe8QfNOIDVvZtt
         curg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796292858; x=1796897658; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ctZnuX2+9ZhnrE1mYxcQyycfGLrDy8rvSm564bSO3u8=;
        b=XU/3tBimp2xrbovoEla/mbg0Shx3Dhm8awP9plvo8ybPbtXBzMjZGHAB5ssrGYWVSk
         0N2PG4CbV+2zQ7if0cAwCaZ0GBK81qjQm4DPo9qaZHuJZxiyhKRehS95dYX3LGSE5RLP
         vBVGfNid84mYCGhVcv8uY3vxw0RB3JSjkTl/+F8mJy7dEkG2y5EwkIFP80uGoTGmcfk7
         2BwsJCh7bRhyGopRCksCn3u7RFQh3bjBlhZAmgE8Vn3GN7vuoWq4ab8tqF6FkAHNACv+
         u4lOAxB/eQuwr0LcJGes0zmPuT6uL2nZ4JQDXSoCHRDfI+zu+CY2LP/pr3SaT6JXC1NI
         ylDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292858; x=1796897658;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ctZnuX2+9ZhnrE1mYxcQyycfGLrDy8rvSm564bSO3u8=;
        b=1tPZ+cm+rOMgb7xF43y4dJKLMCVjQU+/07bRmcfd5yXStC4mzdRGBDBVVebR26/4cP
         DkiOW3O3V7SbdA6ZYpDCI3TqstBxvcSycZz5/fYoNZJvnbA7aDSmhtCqP/Lk7Z8uDPco
         SBdoxbLnYviUndLxbQBHLy5CEU/0D0+rB8uK+NSwEDSL8IfrHfRUMm/3/Lqe82GuLfIf
         KSeDTTsGKQKuzN1MnluOTQf926We8H+YsBBr/Ek2PL2gHet6drxBcU9KmkwxgJf1sQha
         C6ZD0H3BvdXuEuZdVBw1ZjOdWzvAfygK16YUa1zmRJjo8li5rxIG3EoIhiUpfAYpvJkO
         8jmw==
X-Gm-Message-State: APuU4Z/wZswm6R0kKXb1c03LmFUBMHhc0Wp7iE57mDERGJfBBMHjlGYU
	pXMuuUCQDnno6uqFj0R/TihhefGxqTIx2X6QdgvKAJUjXkROiM8ItGxihGkr0DXjht2FJW7MYqh
	5oYalqTYAVjMJIJNfupdY0xSwJiNu2u0Z+g==
X-Gm-Gg: AZFdTZe3kR3ACPKJDB4cU2OgSa4Ptz4iH0utnk6QFWfo9Usaj6aYBiPXixh6CEPmOWL
	jLgPHaB1lZuMLAipxUpTIPgygjA/BBCE5yi34xJRAoxH/RVmQTBYg7cMxvfSUyzXYDS5rid/PaF
	FqDdfMhNvUKfYgrl2kTkSlKFgdaxwMKdABaCHdhmuOsRAS78yRmYxyMNUvrlTApPhiSeGFbd31d
	ey9P62KMFaCUNKwOjnFekwHf5YPAuTAg/7U0i/wnNCAB9YuhJhrn3lPBy1NeztxyNRWQ+zwbOcX
	1Y5LQFwevDQbwP4D+eaFrn0jUzRnz5K1OtDgRw7WoG48W76mbBfd5PQX4LdKnK80cv8XC0OZHSq
	iOGXHmZ0RB7XY86rFQRa5oj5asy1/pzgoUxvXb3k=
X-Received: by 2002:a17:90b:3e81:b0:3b3:b92a:aff9 with SMTP id
 98e67ed59e1d1-3b41c977019mr38660026a91.56.1796292857756; Thu, 03 Dec 2026
 02:14:17 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 02:14:17 -0800
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: 45sangmin99@gmail.com
Date: Thu, 3 Dec 2026 02:14:17 -0800
X-Gm-Features: Aa3M54oiUR2dlTsWe1dXn-Iy_H7PPvaLXcpQDYvE55-RSa4iuuOO_VXayaDnH04
Message-ID: <CAJC8Ox+KGGbiuBzEsQ6iCjXV-yRCkwoFqV+AcQBqCEE2XQEMtA@mail.gmail.com>
Subject: [PATCH mptcp-net] mptcp: return EINVAL for send queue ioctls on
 listening sockets
To: mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On a listening MPTCP socket, SIOCOUTQ and SIOCOUTQNSD succeed and
report -EINVAL as the queue length. mptcp_ioctl_outq() detects the
listener, but its caller copies the error to the output argument and
returns zero.

Reject listening sockets in each send queue ioctl before taking the
socket lock, as TCP does. Keep the queue length calculation under
the existing lock.

Codex helped identify this in code review and reproduce the bug.
On unmodified arm64 Debian 6.12.117 and Alpine 6.18.60 kernels,
bind an IPPROTO_MPTCP stream socket to loopback,
call listen(), then call ioctl(fd, SIOCOUTQ, &n) or
ioctl(fd, SIOCOUTQNSD, &n). With IPv4 and IPv6, both calls returned
zero and set n to -22.

A standalone test of the two patched functions returned -EINVAL for
both commands and preserved the output argument. On arm64,
net/mptcp/protocol.o built without warnings with W=1 under both
allyesconfig and allmodconfig.

Fixes: 644807e3e462 ("mptcp: add SIOCINQ, OUTQ and OUTQNSD ioctls")
Cc: stable@vger.kernel.org
Signed-off-by: Sangmin Lee <45sangmin99@gmail.com>
---
 net/mptcp/protocol.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 550e7aed42a8..a309ef4ad4df 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4350,9 +4350,6 @@ static int mptcp_ioctl_outq(const struct
mptcp_sock *msk, u64 v)
 	const struct sock *sk = (void *)msk;
 	u64 delta;

-	if (sk->sk_state == TCP_LISTEN)
-		return -EINVAL;
-
 	if ((1 << sk->sk_state) & (TCPF_SYN_SENT | TCPF_SYN_RECV))
 		return 0;

@@ -4391,11 +4388,17 @@ static int mptcp_ioctl(struct sock *sk, int
cmd, int *karg)
 		release_sock(sk);
 		break;
 	case SIOCOUTQ:
+		if (sk->sk_state == TCP_LISTEN)
+			return -EINVAL;
+
 		slow = lock_sock_fast(sk);
 		*karg = mptcp_ioctl_outq(msk, READ_ONCE(msk->snd_una));
 		unlock_sock_fast(sk, slow);
 		break;
 	case SIOCOUTQNSD:
+		if (sk->sk_state == TCP_LISTEN)
+			return -EINVAL;
+
 		slow = lock_sock_fast(sk);
 		*karg = mptcp_ioctl_outq(msk, msk->snd_nxt);
 		unlock_sock_fast(sk, slow);

base-commit: 9442ea6c3dc61f5d85d5062eb31a5437c260eba6
