Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343765;
	b=i8z8sipsRHi19G83DM8kQZqjvundWobM1qgLdVwRb/ksTKxeOMecZXs2pxUKv1vBriL2
	 XMZDW/mGy1W9Od7YasnVIsPMETRz5J53P5OP8TkbJA4k8s6l0DsP/ZDpLJSO+cyyK1nuq
	 vlHvdNPrNHtDhvfUGmawMHzhBbOAIhfJjNLYB2Lwi8hwlQaKDwrAfTbQd2FEGxvm4lkx3
	 DhVbGe+DGoG75CUcXdKLj6JTDg5MBCA2XR9yNkRkLAffXbE0ezJ6Jl7MuR3+WpL1L4eyu
	 hS4+66ha3XNRwEG691BgmEMxPCiSrPuuylc6+nyDh1q5RMj3q+uMXlUKrxjhDs6vh9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343765;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FVwdtgq4iSazV3NDQMphpd+2LO2Ug/PtiHI9wmKZuJ8=;
	b=DrR8/nMFibbHhT3bWYEYqSx8DTkcg9f51E7MJqfqlP44AbXoSgKP7mk2JjUhQBCk+xrS
	 pnExF2d8xcY/36wNb6ddjd0QAqFBnhudnogPZ6pV5dcyjlkzo7lhKynVJdcWBJdpI8qS6
	 tgMmPuCeVv4GCFDi7/RgZarTniGGPO6uhFcw+aQfa4dhKh5XN8XDs1SXeoP0yZgzSlBMG
	 TcCWGjD9mFyFVJTsnuUsXuL8ahwAFYvdXVKFmXIj+SNavXJwkq5RrYfl94nFugZSKj4xB
	 phi+dbvG3+lkltQzoq9P8gCOes6D1vJfEoIV557M5n9DRJtgxCn55SYEwff3VDYXvaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH1fpj4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B9A606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 00:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH1fpj4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8BD1F000C2;
	Fri,  4 Dec 2026 00:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343765;
	bh=FVwdtgq4iSazV3NDQMphpd+2LO2Ug/PtiHI9wmKZuJ8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oH1fpj4zCF1UUef25p0eies2sFK3lh6ILwOhIsyWOOUtgcd88zeqEEnlWcWjL6rkM
	 21dMNddKIL+Fncn0b0VhvOkZ8Rqf43o8sfAAflEpIVIrg0/Bkv4wS48eO3LEPqlVrv
	 lVQVVux8Fvf1kV2FCaqrXbzE6NwbgzlxckrFQVoK61lDnz1qKvvWq4AOFQiVFyF1jG
	 pwLN9fEY9OAcn0zPsIrbNaAPdDr2HtS3EBDBRFzc2U6zPtz+RBMpDU3UQ3x/uHrnZA
	 T2mS5+cwXS12Xt/P4QqOOSs5PuW2fBKXQL2DdFitICjRt3nimYjv13b7y0qg2eQzax
	 LCLh/Ci2/Kv7Q==
Subject: Re: [PATCH mptcp-next v30 4/9] mptcp: fix TFO SIOCINQ overflow in
 mptcp_inq_hint
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 04 Dec 2026 00:22:44 +0000
Message-ID: <179634376479.3143.8313496015870286138@kernel.org>
In-Reply-To: <cf64772fec8311fe93fa7e67973cc4e2da2f7d49.1796202728.git.tanggeliang@kylinos.cn>
References: <cf64772fec8311fe93fa7e67973cc4e2da2f7d49.1796202728.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The author and Signed-off-by addresses do not match in commit
  "mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint".

--

mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint

On passive TFO the head skb's map_seq is -skb->len, so mptcp_inq_hint()
could report INT_MAX for SIOCINQ/FIONREAD/TCP_CM_INQ. This patch computes
the hint from mptcp_data_avail() instead. It adds one for the FIN byte when
SOCK_DONE is set, or, outside fallback, when mptcp_data_fin() reports that
ack_seq has caught up.

> Fixes: f03afb3aeb9d ("mptcp: drop __mptcp_fastopen_gen_msk_ackseq()")
> Co-developed-by: Paolo Abeni <pabeni@redhat.com>
> Signed-off-by: Paolo Abeni <pabeni@redhat.com>
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address and the Signed-off-by address
are different:

  Author: Geliang Tang <geliang@kernel.org>
  Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

The names are the same but the addresses differ, so scripts/checkpatch.pl
warns:

  FROM_SIGN_OFF_MISMATCH: From:/Signed-off-by: email address mismatch

.mailmap maps tanggeliang@kylinos.cn to geliang@kernel.org, so both
addresses belong to the same person and the sign-off is still valid.

Other patches in the series have the same mismatch:

  mptcp: add missing memory barriers for rcv_data_fin_seq
  mptcp: extract mptcp_data_fin helper
  mptcp: use SOCK_DONE in mptcp_inq_hint
  mptcp: encapsulate CB DSN field access with helpers

In the patches authored by Paolo Abeni, Geliang's Signed-off-by already
uses geliang@kernel.org.

Could the Signed-off-by be changed to match the author address, or the
author changed to match the Signed-off-by, when this is resent?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796202728.git.tanggeliang%40kylinos.cn
