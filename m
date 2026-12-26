Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262787;
	b=bke9bnPNFAi03vZFeWEoEu13uoQSrFfL2PlkAtKVIQoUQkyv/YmjXzFOGuGoxOUyVTK9
	 hdC7Pqa4jVxrtZyLz/HhYZviJ33rITJ9k1Kh2r01Y3q0SPmDAb7rUBf5EjTXDoz48OIZR
	 QglCwmxrl0j+MPgMRSMt7lKiDMyd7rttVf7oKTy3O+blmFOvHk/MUHR1Bp5OaXLUddDHN
	 8OvUcIh7SINmZmtxRvMQTbF+XHBgkSBL0W4w2rFi+7z23iWW4io8/NH2vl3dYyfCyfBIG
	 DRDoCBc2WK3fse82RcsEvddvuzQDGGTus9h3l06UEVOKL2ucQFdfbBG/VSQXWtPhraA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yclw6qyZiixJ1XThwX0rV3zLs1n/+EFmyIIR/dW5o+o=;
	b=K6gPIB4bF5vKN1KXUZVRd4AhTL5tYgPE2N4fV4B9i3NdcYBFnbN5udBCE6W0dKEIBbMx
	 9aMzrd0SL9el3XYCkw88vypiXXZNW9UEzwSo9eq8nI8N5E2Q9P2E+Sv/pyb/C8SRPCcxB
	 f70DO9Z30V0mwb/vKYZYlszbECHdrvYFWRVZ3FmVUezTsFcZ1/E06TRlFtW+dE51am9st
	 sgCKZc4bYuffuYew06F+OME+l60/2+RzBrIqbobIlpO+q7eRK4bs7fRJ4fYQpVWiT2GUc
	 lLtYul4O+tCIrSCuJWBCMVK/hfYoz/L6O4fXKLm9Gj9eyyk+8dOYTRQk6zY5sd+idpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwvVL5Ch;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701E8606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 05:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwvVL5Ch
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B7C1F000DA;
	Sat, 26 Dec 2026 05:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798262787;
	bh=Yclw6qyZiixJ1XThwX0rV3zLs1n/+EFmyIIR/dW5o+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bwvVL5Chz5wLYtJSIeVDzBJPTdtNrPmc/kQ6iqYV2AzesOmUe2/3NZBJmHI2v+4e8
	 nqUV06hQOVb7NkYaBUOHQ4cY6ITJzC1k1iencG13f+k9XiGB9ZinxyhrrVf3Xx51cc
	 Jp4jomGuYjmhs9S/dwNUGSB1jekdvYeaXWr3SbPzFN+IcfTgkjSrqnZ7EOFKmecW/0
	 6ibaRLKnY5RXXQvXnPJWlb0zs+90ejtw9mdx1bwvbM25lIECGLlBH4ewuOxurkr4H8
	 w1tJyRsZh1X85BMyKwofx2u68XGuvP/hURd4e197JrkhUXYHxB5UHS4tPTBoSBswvl
	 iQKNbUbYSbebw==
Message-ID: <sashiko-outbox-288663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 02/10] timekeeping: Add
 ktime_get_system_counterval()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher S M Hall" <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-2-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
 <20261225-auxclock_v3_netnext-v1-2-c90526c21bd4@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 05:26:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] timekeeping: ktime_get_system_counterval() races with
  change_clocksource()
- [Medium] timekeeping: ktime_get_system_counterval() bypasses inlined
  clocksource read
--

commit ff5feb7faa192d036df9664ba5fd4402c0945abc
Author: Christopher S M Hall <christopher.s.hall@intel.com>

timekeeping: Add ktime_get_system_counterval()

This commit adds and exports ktime_get_system_counterval() to read the
active timekeeper clocksource counter and clocksource ID into a struct
system_counterval_t, and documents that @use_nsecs should only be set by
drivers.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index be72cfd2b1ca0..0b9a0d25f56bf 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -1127,6 +1127,23 @@ ktime_t ktime_get_raw(void)
>  }
>  EXPORT_SYMBOL_GPL(ktime_get_raw);
> =20
> +/**
> + * ktime_get_system_counterval - Read the current system clocksource cou=
nter
> + * @counterval:	Pointer to struct receiving the cycle count and clocksou=
rce ID
> + *
> + * Reads the active timekeeper clocksource counter and records its clock=
source
> + * ID. @counterval->use_nsecs is not initialized by this helper and shou=
ld only
> + * be set by drivers.
> + */
> +void ktime_get_system_counterval(struct system_counterval_t *counterval)
> +{
> +	struct clocksource *clock =3D READ_ONCE(tk_core.timekeeper.tkr_mono.clo=
ck);
> +
> +	counterval->cycles =3D clock->read(clock);

[Severity: Medium]
Should this use the clocksource_read_inlined fast path like
tk_clock_read() does?

On x86_64 with TSC, tk_clock_read() avoids the indirect clock->read() call
(and retpoline/CFI overhead) via arch_inlined_clocksource_read().  Calling
clock->read(clock) directly forces an indirect call on every packet
ingress capture.

Factoring the clocksource_read_inlined check into a helper taking
struct clocksource *clock would let both tk_clock_read() and
ktime_get_system_counterval() share the inlined read while keeping cycles
and clock->id from the same clock pointer.

> +	counterval->cs_id =3D clock->id;
> +}
> +EXPORT_SYMBOL_GPL(ktime_get_system_counterval);

[Severity: Medium]
Can ktime_get_system_counterval() race with change_clocksource() and
dereference a disabled or freed clocksource?

timekeeping_notify() switches clocksources via stop_machine(), which only
waits for non-preemptible sections.  Because ktime_get_system_counterval()
does not disable preemption and is exported for general callers, a task
can be preempted after loading tkr_mono.clock:

CPU0                                 CPU1
ktime_get_system_counterval()
  clock =3D READ_ONCE(...tkr_mono.clock)
  <preempted>
                                     tegra186_timer_remove()
                                       clocksource_unregister(clock)
                                         ...
                                         stop_machine(change_clocksource)
                                           old->disable(old)
                                           module_put(old->owner)
                                       devm teardown frees clock / MMIO
  clock->read(clock)  <-- use-after-free
  clock->id

Even without unregistration, drivers that implement clock->disable()
(such as nxp_stm_clocksource_disable()) disable the timer hardware inside
change_clocksource() while the preempted reader can still call
clock->read(clock).

Wrapping the clocksource load, read, and id fetch in guard(preempt)()
prevents stop_machine() from switching or tearing down clock until the
read completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-auxclock_v=
3_netnext-v1-0-c90526c21bd4@intel.com?part=3D2
