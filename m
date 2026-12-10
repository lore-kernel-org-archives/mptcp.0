Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941145;
	b=PeMdpjSx5WOuKqaOciKmRqHu/1tBt2ebAZx7jag6C0E8F+tKu9G0IvDQftzGx1TKFMrH
	 q/iwvK3MYww3gIafrjaS3WNqwddV8CyXK8ZQh4I9RZ9vvCIznkdKn0AvDaU2qUsK2SD0M
	 ZUCCTu8wmATHzkv4eG/yWnCgBgVDmTANZiOQu6xkk8dh1+O8lN//1biE6p2BhBQrFGgd7
	 lVB4Xk4iS8y9olaKQBzf25Wspxff/jqguag5lxYYCeYF4UZBDjrGHb1cpOpWKC3eKMCd0
	 4Luvbksg3HwDMbQkIth3YtYxNjUcd3/scXLLdVIDBpunpNCeLjPFuHwsCtZtjw6l6HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941145;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BK+hgbEu8ElXsohVaHgiQEeMCbJ+u4iazyO9DYR5g10=;
	b=vtu5RmozFT+kxX5srt2wpvgcTlayifpm79VK1Y0YG8BqlT4O+EN03/dii40xlVLmAhIB
	 +0Oo1tJWQHnrNGwZ5QMQOXqtGHrYdBtiJSlfl7IPSsd/OuiyM7hAtaIz5kTE3Df8XyuF/
	 2VNZGaumkcc0pIT8nbjIcddKDiOULY9PjgoJDXEpAHmQc1q5jML+3H1YkpkZoeuuevzM4
	 vhENw4sFUo9jBIiqD+bkLgz+Mr2OBSl1eLwkEwb6efzWbcSKKsG04poptEzejbFpJpMr8
	 WrEvxUB5Z1TSxBmptIU7fOfGULNNp57UyKVSs6LbjCU/bSjbcaFoNy7Hw091DdRQfww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Scc4HoEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9DF606A325;
	Thu, 10 Dec 2026 22:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Scc4HoEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040181F00936;
	Thu, 10 Dec 2026 22:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941144;
	bh=BK+hgbEu8ElXsohVaHgiQEeMCbJ+u4iazyO9DYR5g10=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Scc4HoEpzVR4AfZ/xuDqkY3XMDnqtLDVR2b8o/X9kVld6tGk5/YApREEVBnWfGr20
	 /otnC0+mF780M01K8V8nPjiY2m6VtOLIp40FAZsTfjNSRahYrI8YydIxKpWJ5uRHbg
	 18kZuDaDiJqvE0AWqV05iT+oETYDdolaTYbPct4E3Z+EkynoDQdCi/ZDisxcF5H6uC
	 FPt9b40vVyB+kBuhoqQKPFiIGOj6s7MrjMh8k7lHeZlY7S9j7NsGeydH0a2l9bGpQy
	 /AZi9gvhzYX3d4N35rKRt/CyERlbSVTliceCb4SHkCWt+x6SCKwg7BxC3Nxjg95893
	 WO7XEhM6IxIfg==
Message-ID: <36436080-51c6-4fa4-b8bf-1948edeb8086@kernel.org>
Date: Thu, 10 Dec 2026 23:18:51 +0100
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
Subject: Re: [PATCH net 3/9] mptcp: start close timeout on initial sf shutdown
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-3-60e7d20d3bb6@kernel.org>
 <179690876447.3148.12867329067626167338@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179690876447.3148.12867329067626167338@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 10/12/2026 14:19, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> This branch always calls mptcp_start_tout_timer(), whatever the msk
> state. Does that match what the existing check just above does once the
> first subflow reaches TCP_CLOSE?

(...)

> For a non-orphan msk that is not TCP_ESTABLISHED (CLOSE_WAIT, FIN_WAIT1/2,
> LAST_ACK, CLOSING), or that is still in_accept_queue, the existing check
> would move the msk to TCP_CLOSE and wake waiters right away. With this
> patch, wouldn't such a socket instead stay open with blocked send() and
> recv() for the full close_timeout (TCP_TIMEWAIT_LEN by default, or
> net.mptcp.close_timeout), and then be torn down by the worker through
> mptcp_do_fastclose()?

Yes, but this is not a regression: before, the timeout was not started
at all. I confirm that with an RM_ADDR for the ID 0 in FIN_WAIT2, it
wakes waiters right away. This can be fixed in net-next, by processing
the later close of the initial subflow (as suggested).

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

