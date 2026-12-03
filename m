Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293657;
	b=OpKZwwQdVuHUT51tBuQJ+lqjDDEUkEdDisAM/ZwWgPhfYEcxmfXhbAf1MPeJzHgKwMWv
	 izRvs+Qepw2nD6ZrpVv+N2fiSDdsMZ0b07naBxg90qVFDUQs9lGDOMsdTtkANAMZpzmfi
	 IgBxu93CAl2snBGdYqsINBiNxpYONjuOjhpG8w68b1yq/GRmruVSLQCuCsHzdymHKKcM9
	 kfu69WG7pUIBd05mUMxR04333YS3xq2LWs4iwC1eJlWApfuyhea/mjmJmI8E18uPJGqkR
	 yy0EveJj5pEg1rGozZeVtzm/q+3Y88/qC1klLx8KNnrEY5ChsbO967KmwnRS6Zn3ThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293657;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ll1gKXuPDISV/sC7SxjLugC3fqQVSO/cBDDMry5oDt0=;
	b=m9F/WXCZziUrS6b0qo6paLTBWywVewA2m42iW9xDeEfgW8ZvpAku1hzWXszHjaDWruMw
	 XSJKTqXVYb7VIzcunXL8B2bJc1XSi+8auxLWhYUg5ihRCSB6AErkei77PAshxI/SuAzCC
	 qE2b30i75+lVKio4O7PQK1ftpumc4I9KEmPJEo0EEWuyLs1WrdNu+iCorCGBdMnAtV/x9
	 3mPXtRlXoJxSDsGd9VB3NZV4ElHmfpdNWxDcSu1wq1Lt5GTPC5R0/HyeEuXD+AYTCzP5F
	 1DTGvIF6DXc9v9jcM6iE0IN6ivmIDGuOOY84FmBs0nNCBGjmNi+uY3IQBOJvcKqEn6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohW3yURQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BCF606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 10:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohW3yURQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E27B1F000C1;
	Thu,  3 Dec 2026 10:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796293656;
	bh=ll1gKXuPDISV/sC7SxjLugC3fqQVSO/cBDDMry5oDt0=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=ohW3yURQo1VVq34Cf7JPDQJ0lUMhBLR8ZqeSE9rvUKbjYbJPabom1195sjXcPE2gj
	 nvrwhv4pVZaMtQKqqL76T10Yxl9HG5UDdNKWqmzkR/Vm2SyB7DGkSTKe4FaHE4OlyN
	 yZNnaAic4aYH6JbOGv4N4WmX0tpby3sl5fF7rz+UqDl5wEc0yzp73CjOJmCC6vUvcH
	 erNLuq7ANPtr44nJ9o3SFPsO4s6GsAoJuiXEpuIR84k1r+sqPhrH0W8VYYjxcgWBD6
	 mmmpByAFKC87TfoYUTt88HbAJcBr/fys4L7bhuBVEjycE9G4A3Fdlh9JCWp+iS/TAf
	 ck4572h0K9Zuw==
Message-ID: <ac4cb5d1-60f8-446a-bbfc-6448a947c2c0@kernel.org>
Date: Thu, 3 Dec 2026 11:27:34 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH mptcp-net] mptcp: return EINVAL for send queue ioctls on
 listening sockets
Content-Language: fr
To: 45sangmin99@gmail.com
References: <CAJC8Ox+KGGbiuBzEsQ6iCjXV-yRCkwoFqV+AcQBqCEE2XQEMtA@mail.gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <CAJC8Ox+KGGbiuBzEsQ6iCjXV-yRCkwoFqV+AcQBqCEE2XQEMtA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 03/12/2026 11:14, 45sangmin99@gmail.com wrote:
> On a listening MPTCP socket, SIOCOUTQ and SIOCOUTQNSD succeed and
> report -EINVAL as the queue length. mptcp_ioctl_outq() detects the
> listener, but its caller copies the error to the output argument and
> returns zero.
> 
> Reject listening sockets in each send queue ioctl before taking the
> socket lock, as TCP does. Keep the queue length calculation under
> the existing lock.
> 
> Codex helped identify this in code review and reproduce the bug.
> On unmodified arm64 Debian 6.12.117 and Alpine 6.18.60 kernels,
> bind an IPPROTO_MPTCP stream socket to loopback,
> call listen(), then call ioctl(fd, SIOCOUTQ, &n) or
> ioctl(fd, SIOCOUTQNSD, &n). With IPv4 and IPv6, both calls returned
> zero and set n to -22.
> 
> A standalone test of the two patched functions returned -EINVAL for
> both commands and preserved the output argument. On arm64,
> net/mptcp/protocol.o built without warnings with W=1 under both
> allyesconfig and allmodconfig.

It looks like I have the exact same commit on my side, but I was waiting
for Geliang's branch to be applied first:

https://lore.kernel.org/cover.1796101973.git.tanggeliang@kylinos.cn

Did you send the patch because of the report from Sashiko on my v4? (or
because your LLM saw it from there?) If yes, please send a message first
to avoid such confusion and extra work.

Here, I need this patch to silence Sashiko on my next batch, so I suggest
adding your Co-dev-by + Signed-of-by to my patch. OK with that?

(Also, I don't think that's urgent (an API detail), so need to cc stable.)

=================================== 8< ===================================
commit f69800fa7b2e0ed7ac93cb314c4b3b1a16be1d13
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Date:   Wed Dec 2 09:31:08 2026 +0100

    [mptcp-next] mptcp: ioctl: EINVAL for SIOCOUTQ on listeners
    
    The SIOCOUTQ and SIOCOUTQNSD ioctls on a listening MPTCP socket returned
    0, with -EINVAL as the number of bytes: the error of mptcp_ioctl_outq()
    was not returned as an error.
    
    As with SIOCINQ, and as TCP does, return EINVAL in this case.
    
    This issue has been found by an AI code review agent (Sashiko), while
    reviewing a selftest using SIOCOUTQ, and confirmed with a small program
    calling these ioctls on a listener. Without this patch, it got:
    
      listener: ioctl(SIOCOUTQ) = 0, value -22
      listener: ioctl(SIOCOUTQNSD) = 0, value -22
    
    Fixes: 644807e3e462 ("mptcp: add SIOCINQ, OUTQ and OUTQNSD ioctls")
    Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
    ---
    v5: new, for mptcp-next, for an issue spotted by Sashiko

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 69ec4023ffaa..0448d7147979 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4474,9 +4474,6 @@ static int mptcp_ioctl_outq(const struct mptcp_sock *msk, u64 v)
 	const struct sock *sk = (void *)msk;
 	u64 delta;
 
-	if (sk->sk_state == TCP_LISTEN)
-		return -EINVAL;
-
 	if ((1 << sk->sk_state) & (TCPF_SYN_SENT | TCPF_SYN_RECV))
 		return 0;
 
@@ -4515,11 +4512,17 @@ static int mptcp_ioctl(struct sock *sk, int cmd, int *karg)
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
=================================== 8< ===================================

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

