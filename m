Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943377;
	b=2ViTkDOfZ/nNaXLjaIu5CA/h7DOr1DvgmqgYkMaW4BeZli8E5IKCxLybo2yCfjvmNRhx
	 tXiZP5TtXU9M+uQQ93KJ2t6+nOE7za+tNOO2x9OputT+vMtI/1xzFs5Q61hNgyKGCH9hL
	 ZCll04udXBFcXnlHg3HHLYTh5nPCpautSTx3P8zxB4TzgBz8AOS1bgEZ+5Q+AG1Lsy14a
	 fT/B7JMiH8zyljg9TpVpl+4pYEgBm7dEVsSmf5sT25YS9WRzEtJJ1x9ddXHqdZYdD541P
	 X3eMxJC03t9e7GBV8tiilCoCMp4BEQdoGnF5nhhCOn1QhPHXxleFAXL/Fj6QpO92Eww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943377;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ei4vP4bfCq44iy+5Ksq2L8ZCPB5VulN6S7oZCEv5+/U=;
	b=Cz7HZmgEYbwO+3CFZlF7utYYkZy3Ydl2s5aDcCxj5dyySXvlzbCLzAfQS+QKpgcGDOJt
	 aUqYw/nyRkY/cNCAdI6J5bFdm4y4lnYdnky/fXKtOK0uHjMm3n7r4NQ/WMkpW8z47ZH1/
	 ZDAioJrUBRLg/cOjyqy4Mzw+z/U3z9VOKyjPkV8YEeKKkmKHnTN8tygadi/Xd66woTI13
	 N7ONJ4hDgxeTV2nO8ItjwqOKReIwoM5fOouRRWdzN5JkF2FSBuwJogpxlZ9hXEwhDi1bV
	 nR4WrN/b08VMxYZP0H2rSRDW6gqPE2VRrtho/o1Ve6RYZQ+YWeY+9El/A4cB2EzB6VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7jBhTxZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98D2606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 22:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7jBhTxZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E06A1F0092B;
	Thu, 10 Dec 2026 22:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943376;
	bh=Ei4vP4bfCq44iy+5Ksq2L8ZCPB5VulN6S7oZCEv5+/U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k7jBhTxZuiSEm3cWuLCNA7x9iA8iuG3YevZT3R5BZpwl8zYYZJ4tfP2jcN7PBKjXl
	 XKfI+9466uXqsKHV8htEGq33TFZte2k7pb6bsSKCX2oUzVBMK8G71N2LlnP+MLIAXf
	 TtsKBTeJkWjGdiKMgrTOovMI7FK02DuxlXavzO1l/F9rzwh69QOd5ydcsKczhxYSnI
	 6s2Yf7XUdGuuQYmTVwj8B/G0O1QAFV5KL03FdDL0wrTDz9kwqWuvluXQNcxHS0zWjc
	 ksBm3gh+IEvth+Y1ZxKWETvJdizPyVO2yVmofqTRtFFCTRnT9On3jdHQ3qJgYOdkV3
	 dwDp6rarEX0FA==
Subject: Re: [PATCH mptcp-next v14 04/11] skbuff: factor out
 __skb_can_coalesce_netmem()
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 10 Dec 2026 22:56:16 +0000
Message-ID: <179694337602.3145.17597318763243175494@kernel.org>
In-Reply-To: <40366798b2a72d068e197379b3e7ed03c148d60d.1796808587.git.tanggeliang@kylinos.cn>
References: <40366798b2a72d068e197379b3e7ed03c148d60d.1796808587.git.tanggeliang@kylinos.cn>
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

- [Low] The author and the Signed-off-by use different email addresses.

--

skbuff: factor out __skb_can_coalesce_netmem()

This commit moves the page/offset contiguity check from
skb_can_coalesce_netmem() into a new __skb_can_coalesce_netmem() helper.
The skb_zcopy() check stays in skb_can_coalesce_netmem(), which now wraps
the helper. The upcoming MPTCP MSG_ZEROCOPY support will call the new
helper directly.

> Author: Geliang Tang <geliang@kernel.org>
[ ... ]
>     Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address and the Signed-off-by address
are different. The author is geliang@kernel.org, and the only sign-off
uses tanggeliang@kylinos.cn.

Documentation/process/submitting-patches.rst expects the author to have
a matching Signed-off-by. For this case checkpatch.pl reports
FROM_SIGN_OFF_MISMATCH ("From:/Signed-off-by: email address mismatch").

Other patches in the series have the same mismatch:

  mptcp: use local variable tp in sendmsg_frag
  mptcp: use local variable subflow in sendmsg_frag
  mptcp: remove redundant orig_offset in carve_data_frag
  mptcp: widen data frag fields to u32
  mptcp: add MSG_ZEROCOPY support
  mptcp: handle SO_ZEROCOPY in setsockopt
  both selftest patches

"mptcp: drop redundant wakeup after errqueue splice" and "mptcp: forward
ICMP errors to the msk error queue" are signed off as geliang@kernel.org,
so they match.

Could a Signed-off-by for the author address be added, or could the
author be changed to match the sign-off address?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796808587.git.tanggeliang%40kylinos.cn
