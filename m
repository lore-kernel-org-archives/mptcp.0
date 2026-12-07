Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638151;
	b=rarTTUu/MVShsDkDte8A/lY/pyOVv+C1ASrUDRiqt+vfVPp1YzoE9VFDlz7eGqaBNPpj
	 y30PhtWwJswcJDxXqYnW0PazQuDJCvXhL6LhXINYsYDSrQHU8cF4vB+0s75sDBGUB0Jbi
	 JCYvi8W9LUAE1BV8e+/OXL2Jq6uZ8ckjh7E3ujCDg2b1pU4MA1vKdYMUPNVQMv7y4/F4D
	 +6AzZRYiRLHhuJSnAiigI2NtZQX2w7GJuQgADpUVZ09czLUrh08GaOehlJWjrGfN24btK
	 USvIAzAahZpp71FTSS2mj1PGWohclNb7FfsBov2g/+Vkehkk07311SJ1xyfniS3cPxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638151;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=W+0l8jjy73Kt9i5PDuZGQSkBcI557SEl9wRxO7pOfYk=;
	b=nu/3W7C3p2ix/rAptULkomXaqxq8NmyBrvs+tOWyuryUe+xKzTI1q7ipy9ar3dNIWHxa
	 fNWTlJSlOzdUFIsw2ft6VYLyFL0q+qvFTIuByCH7m6Bo4o2TJ4jKj+RlgWWK2uH2p7kS2
	 Y1KcY2mJ5aJoCcoKIRqlDGNZO1fKZVznh0jTPUVYGw10mno1Ngs6FTbgTyB6UlyIwN8T4
	 hV+pVz+cc9aEF2dvSnAk1yruOMN85adzHR02n9gkwMOmfgWxgHHDNV4J/kRlW0niZ1QNz
	 NN2+EvBGLFPQKzYP1U8qObulxMeXbdjejr0Pl+s7mPKDK72lfRm8+oEALaxhAtdcGsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzNRu0jK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A60F606A31D;
	Mon,  7 Dec 2026 10:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzNRu0jK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18711F0093B;
	Mon,  7 Dec 2026 10:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638150;
	bh=W+0l8jjy73Kt9i5PDuZGQSkBcI557SEl9wRxO7pOfYk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FzNRu0jKeI2qCIJ0mlLrdytMfDxpZxdXqtewehCLDrHRpmfmQCDEs15WTZobggMRT
	 SJBhTm0IyjmScYqKKaKrT96Ex10BeyDAKWBC6NKJuG6Tktai/Ob9+jvE51d4m+K/L7
	 rdjSlftPu+YHJkZzESvRgg+PnTc2FoEnT4vOxNyhmqeblrm2I20ecjcAK0/n8g9uw5
	 ifSpFjNLeXopwYQ7FFzBD0HqR8UfaCF9/Cd3hbXRYBFNecHzVNFJDTV8jNkfTDKfqP
	 bLq8O7q+Cfoidu1Ex5Z+aKt4WeqWnvuDa1KVPjDb/oJxf/uLK0BsHawU9SYXdpF8jy
	 jx/FFMw+uzItA==
Message-ID: <fa1a894d-ab6b-4dc4-96d9-8fda212f0f3c@kernel.org>
Date: Mon, 7 Dec 2026 11:09:03 +0100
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
Subject: Re: [PATCH net-next 00/10] mptcp: misc improvements for v7.5
Content-Language: fr
To: netdev@vger.kernel.org
Cc: Geliang Tang <geliang@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Yonglong Li <liyonglong@chinatelecom.cn>, Shuah Khan <shuah@kernel.org>,
 Florian Westphal <fw@strlen.de>, mptcp@lists.linux.dev,
 linux-kselftest@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>,
 Quanye Yang <quanyeyang@proton.me>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-trace-kernel@vger.kernel.org, =?UTF-8?Q?G=C3=BCnther_Noack?=
 <gnoack3000@gmail.com>, Mat Martineau <martineau@kernel.org>
References: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 04/12/2026 22:44, Matthieu Baerts (NGI0) wrote:
> Here are some unrelated improvements for MPTCP and its selftests:
> 
> - Patches 1-4: make sure RM_ADDR are not lost when receiving or sending
>   them, e.g. when they are close to each other or to an ADD_ADDR. These
>   are non-urgent fixes for issues found by code inspection or during a
>   review, that can be backported if needed.
> 
> - Patch 5: annotate lockless access to msk->scaling_ratio, reported by
>   KCSAN.
> 
> - Patch 6: print the right netns name when dumping stats in the
>   selftests.
> 
> - Patches 7-8: fix unlikely issues in the sockopt selftests, when read()
>   returns partial chunks, or the connection is closed early, but that
>   silence quite a few Sashiko reports when modifying this file.
> 
> - Patch 9: add a new msk_is_mptcp() helper, that will be used to add
>   MPTCP support to BPF sockmap and Landlock. Sending it now to avoid
>   conflicts in a future merge window.
> 
> - Patch 10: print stats before closing the socket in case of poll
>   timeout in the selftests, to help debugging such issues.

TL;DR regarding the AI reviews: not worth a v2 to me.

(I will look at two follow-up patches for 2 different improvements for
 -next, but shouldn't be categorised as "fixes", even non-urgent ones.)

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

