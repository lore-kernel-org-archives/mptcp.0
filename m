Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941192;
	b=OdyK1k8Vh1LMYePTM8XiIMRbMCO9QhNjJ4cQLOmh8CJJfN7W9IjYJzMvoQrf6cAE1Uea
	 Z8mERD48ChW0xRk8DlF9o8BhAcyGWGth+D85RC6E82v3Hmr7ER1HnoYTuM7b6vaUVzP1Y
	 XeBnf7XZTB9fHwWuZlOXKX4qCKvaeMiG9d0UES1sJ8oUye8tYCJRm+Reybn3+wYXB+FlN
	 r/zhM0wr8ZqEkjPlw9Z6a+ZvI3ZTMJX3RAbPiT8YLDLkVH5vcm1/EgTd1sDCLrSSuk7RQ
	 y335aJZbwynHri2DioUF0PhXH/ASqh0sKOOy/ztwZUL+kL3iXJFiB43uFWuP4MD42rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941192;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9OIfZw2xvLgTEGap1a191iSH+huLhHKEB4kvwcg5938=;
	b=Jq/dDI/+v5rWE1KN08Nf/MGwcwmSOZiFbQLjHpl/syBpQiPrD9iMJXNDApTl8oTDVqdl
	 fmpwUsA6WGjpkuHwB2fxEDZ1EgPGkYRgbBSPPv+mqZQ4YqaK/qNQjp0mmOMd8T5VmqYzO
	 0JdIGhJMZylbBiE2UT+5DwD29TQ3Tzr1uGlKLgp9ItpRgJTmbLkn62nWYbJRfj0pHfxaw
	 Y7a8hq06iHCP9B79RjdE+hTTddSIDG++xZCK44M7QKj6rNibL3pHuAX9dpXaBRdUQ+giL
	 zAEWKD6IofBVbTdHCBRqV2y3H7UQGKJqHY4CIWpUGJc2gT5fCDI0oiYx1pdLOBAuvDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XWne/kN1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8F9606A31A;
	Thu, 10 Dec 2026 22:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWne/kN1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A651F0092B;
	Thu, 10 Dec 2026 22:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941192;
	bh=9OIfZw2xvLgTEGap1a191iSH+huLhHKEB4kvwcg5938=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XWne/kN1kKgHzVxXzYH+g9o7q9qHLNtYHgImcVMXWD9wX39FwGXPeZpmZpNGnewjp
	 /s4/KQ337jTZAOLGt5QwJP079yrbRYRl9hoLCs6FDHUYzi1b0THo1VG+32LKqwL9eI
	 XT/m5S7c0S4E5X6dhJdDoFgbQ+qZABQJaG4KNQqdYQexm77lXGehAs3xmfWFKZMf8B
	 xaCqMLbm2ZdHmApPCUI8seKkN59P+yWrwDED2DxJk3JTP4+PPH5hiTK+zcNFeVpA95
	 wDN+KRI1kW2rmRsoJupko/fORBDJazlCQs9PsnTf0BlZVyzxPpGB1hfaJ5VjFrn2To
	 hIjvUJYEVNRAA==
Message-ID: <7639b885-cee3-4406-a359-21368b5297f2@kernel.org>
Date: Thu, 10 Dec 2026 23:19:18 +0100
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
Subject: Re: [PATCH net 7/9] mptcp: do not fallback while old data is in
 flight
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-7-60e7d20d3bb6@kernel.org>
 <179690876835.3148.7397437016062156394@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179690876835.3148.7397437016062156394@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 10/12/2026 14:19, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Once old_data_pending is cleared here, mptcp_try_fallback() and the
> delayed infinite map in mptcp_sendmsg_frag() allow a fallback again.
> Is a fallback really safe at that point?

(...)

> The MP_FAIL case looks like the most direct trigger, as this patch
> explicitly waits for the bit to clear before sending the infinite
> map, but a middlebox stripping the DSS once the bit is clear ends the
> same way.

This offset is pre-existing: before this patch, the fallback was not
even delayed. It is fixed by "mptcp: continue the last mapping after a
fallback", in the MPTCP tree, which will be sent later.

(...)

> [Severity: Medium]
> This check only exists in mptcp_try_fallback(). Should mptcp_subflow_fail()
> in net/mptcp/subflow.c also refuse while old_data_pending is set?

(...)

> Would it avoid both problems to refuse in mptcp_subflow_fail() while
> old_data_pending is set? The caller would then reset early with
> EMIDDLEBOX, and the peer would never fall back.

This needs DSS checksums, old data in flight, and... a corruption: this
is theoretical, and not worse than before this patch.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

